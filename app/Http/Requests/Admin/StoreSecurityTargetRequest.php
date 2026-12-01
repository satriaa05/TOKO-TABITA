<?php

namespace App\Http\Requests\Admin;

use Illuminate\Foundation\Http\FormRequest;

class StoreSecurityTargetRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true; // middleware yang menentukan hak akses
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'name' => ['required', 'string', 'max:150'],
            'url' => ['required', 'url', 'max:500'],
        ];
    }

    public function withValidator($validator): void
    {
        $validator->after(function ($validator) {
            $url = (string) $this->input('url');
            $scheme = strtolower((string) parse_url($url, PHP_URL_SCHEME));
            $host = strtolower((string) parse_url($url, PHP_URL_HOST));

            if (! in_array($scheme, (array) config('security.allowed_schemes', ['http', 'https']), true)) {
                $validator->errors()->add('url', 'Skema URL harus http atau https.');

                return;
            }

            if ($host === '' || in_array($host, (array) config('security.blocked_hosts', []), true)) {
                $validator->errors()->add('url', 'Host tidak diizinkan.');

                return;
            }

            if (filter_var($host, FILTER_VALIDATE_IP)) {
                $validator->errors()->add('url', 'Scan hanya diperbolehkan untuk hostname, bukan alamat IP.');
            }
        });
    }
}
