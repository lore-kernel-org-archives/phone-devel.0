Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325727;
	b=DjXm2OOD+v+fHOorpXD3jSrnjwXyACHnFUE01GYflMP5LwOkE5Su2DzAJ1WFVyBiO7h7
	 KqiauTUj0D6hfvo2o/eRDUFPFoYxhx8ix2PSzwrLnlbkASQEZ9KdEVvszPvx5IJGAUcgw
	 L0Lv7jYAwKEkP8DO5axIym0PGfpwl00BikMrBJkNSn0M8SEZC33PTF5x15X7bmQjh3Se/
	 xEDGndFkIHUUu28gzMFCgdDkqPo1mmijbOoehfp2E68FN8UoawzOF8eGK9QxUJyiB839y
	 i/5YAIh7YwqZQ2d0c6OBdYJfC0Iu6ZGCXvKM/S+L3rmZb+w7isXLkzYiqm/nXgeYx0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VdxcZG4OM8ECPb/h/0+QO11S7Z0pWnqAD3HuWbsha2k=;
	b=Ty4fJz1c+yAgQ7DPwEAkE10gSDM0H2DiEzMjpxOAceLE47Pkpk7gXTnLRsM6br0366EX
	 LqR15ozkzRhy/WW2qQrRWdjffff7dlsG+a53TbUjRwAM1lVWtz2LQ292/NaLIUkVZ7jSs
	 ofWuLCso9y+RQXPR52WrJK+UbUy3fvIQhWLfdUCbex6akZ18TAbS0hBqA9kOoGsBCIR/u
	 66yvyBfuGx6wzRD4JM50sQYw0WB7zSb4vT0CA03JbmK59TO+SwoJOgrG1buNVk697uvIL
	 6O5KN9yucqmYo35XFrBFVbaxv8dBsHKKqJHZH+/nvI5DJ8XwLOVqXLjhzy1SP/YDfEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cle6EMia;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FD3606A691
	for <phone-devel@vger.kernel.org>; Thu,  3 Dec 2026 19:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10FD3606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cle6EMia
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so1283125e9.2
        for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 11:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796325724; x=1796930524; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VdxcZG4OM8ECPb/h/0+QO11S7Z0pWnqAD3HuWbsha2k=;
        b=cle6EMiaIIlkIU8sfF8zAAL7QqHHLwdGAH/sFeDDKnoUTv97zoJ+U57gsevwx52rGQ
         XnbRlkjJ5M9fKtIT8vyVbudkzf8OCjHDV6I80fFdMKoRw+79NVrJBx3RwcvfuAmUQpP2
         7TgQGRlVSSfdQBw1VzowPgh7JROrlWKQ8YZ5AQ/Fb1d/OnvNOxlg4rlv1eDkGRxSFtpF
         png/p/2izhOtamKbp5/9KDAJCe0Gj/qh9ud++mfH+WoOyuALiHrAYV5XhQ/55vW9/5yC
         LjZBty9xA+1t7S7VMBigDFsVOmM9SuC9fMVRW/rvNjfRvSOWAAsFsMF7K49GB4GV78T9
         fsEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325724; x=1796930524;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VdxcZG4OM8ECPb/h/0+QO11S7Z0pWnqAD3HuWbsha2k=;
        b=o221mC0Xstk9+C+lt2GyOBavjOCUtCZgv1Es+HnQhJvT0r5PY5TTC1zT4R7YTCCL4o
         vgI6lI20MQftSizfPiHqNga6uBa+mOva30on4B3w+PSJ1PPrWQhuDEVhvluCSYMW/612
         lBS0SDCy+/C+hymyKjuXKcPxjI0s3AM+ntwQA4B3TVDOz1C5J2mMHLPDq/sQpKDy1rb/
         W2g/4YXxoMeafVncVKykwbVPvSC1VktfubXXIvG+OrqThfjOxeg0A7EiOWAkaGQUDFoj
         7gjBMY0kehSFVWmYC1tU7qRbYp0kjyLqrF/1S+9JnXtme/UCy8S73nJQF2w++79Xmjhn
         AcLw==
X-Forwarded-Encrypted: i=1; AL+hErErNyEms4/3Wevg0wzjDxObqhfTd6l/mMpG/YCuuoxB8PTQH0dF8OO3wzS+YoyTWAaFFvqTgX69QdapVA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+BVp5efdZ1gz4ah0f93h7090vdZ4FqQ59ZUYcoYac0ZcLy2XFV
	eoBHiVm6dcv9ZbPRBaXFFxUJG39M/2CEpZJ99RESRMH8x+ZKF6NH8KK8bPsGVASLBfU=
X-Gm-Gg: AZFdTZdWIA813iIGt8AEbI/Qm3ulozHjqunvjpzYVxFcsfLvorxNn27JA+LlAGefxwa
	6UYCN/SfawV/41lOXseRgYN0fJxlQ9IMk5vkn+x/c4x6Smq6r0B/RIAy8HVPR/q3yr2JCNomP5W
	rY0+BPNhcyCD68w+1XrRx7FT6Gss4MgLX8kmFdSlR/wsH8meUNYpRaVAcj30XUW1ByCObO3WGkU
	xy6mKLftXQFR5h1Lsa8ss7Jj5vA5YWPmGVebPva0gcLP6+JpwZhiRLO4E4ad/BV0q+4vwO8P3aA
	OUFeWcFOJVpyHlbsa2eZFFB8xbd6vky4OLnCEAwmTquFth/TPqr6NiJqo1KdyADrWDLT6vEEaRb
	DtJCH7Vqwh8ziwE729ef0e7Edi0oUHvQLh74mIT1crmqMVatfLj4Oovu5l24CXnbxCa76DLyNk3
	boTxMMBL+A85ff36Lc0e1MZrfnqHg4VQIoruUt7117ZSvA/TKyNrEWHk7V2FUaTb4S/kY9GEgkm
	RIaaQYzujbjl6P1WVPUXAwl2u1PtWYx5FMOjKT9yk1eAUud+eXQDd62KKPSo+UoE6zOUBa9ojCi
	iqTxlyz2dOeDB50uYS83tChEeSwMloO/27KwPtlGdde3K1hly6UoJOpp0rdYjcy6psI9NdWTKss
	1grYOC+QdPKQilbVAsbTv8I0rb/AO+Xc=
X-Received: by 2002:a05:600c:83ca:b0:4a1:9661:14b5 with SMTP id 5b1f17b1804b1-4bb888176eamr933399475e9.29.1796325724197;
        Thu, 03 Dec 2026 11:22:04 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm632898625e9.3.2026.12.03.11.22.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:22:03 -0800 (PST)
Message-ID: <6c4e3c7b-ee1e-4769-a4d7-6ea534728f9a@linaro.org>
Date: Thu, 3 Dec 2026 20:22:02 +0100
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] drm/panel: boe-bf060y8m-aj0: Correct display pixel clock
To: Dang Huynh <dang.huynh@mainlining.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sam Ravnborg <sam@ravnborg.org>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org
References: <20261109-pro1x-display-pixelclock-v1-1-c81453fab5e4@mainlining.org>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261109-pro1x-display-pixelclock-v1-1-c81453fab5e4@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/8/26 22:32, Dang Huynh wrote:
> The driver has been using the wrong pixel clock ever since it's
> submission.
> 
> The panel is 60Hz, but the mainline driver ran at 165268 Hz
> which is 61Hz and the following formula can confirm this:
> (1080 + 36 + 24 + 96) * (2160 + 16 + 1 + 15) * 61 / 1000
> 
> This causes the panel to show heavy signs of ghost touches, making
> the display unusable for anything practical.
> 
> After the pixel clock is corrected, the display no longer show any
> sign of ghost touches.
> 
> Fixes: a19125a28112 ("drm/panel: Add BOE BF060Y8M-AJ0 5.99" AMOLED panel driver")
> Signed-off-by: Dang Huynh <dang.huynh@mainlining.org>
> ---
>   drivers/gpu/drm/panel/panel-boe-bf060y8m-aj0.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-boe-bf060y8m-aj0.c b/drivers/gpu/drm/panel/panel-boe-bf060y8m-aj0.c
> index 84c21c62a43e..b1f428e0808d 100644
> --- a/drivers/gpu/drm/panel/panel-boe-bf060y8m-aj0.c
> +++ b/drivers/gpu/drm/panel/panel-boe-bf060y8m-aj0.c
> @@ -168,7 +168,7 @@ static int boe_bf060y8m_aj0_unprepare(struct drm_panel *panel)
>   }
>   
>   static const struct drm_display_mode boe_bf060y8m_aj0_mode = {
> -	.clock = 165268,
> +	.clock = (1080 + 36 + 24 + 96) * (2160 + 16 + 1 + 15) * 60 / 1000,
>   	.hdisplay = 1080,
>   	.hsync_start = 1080 + 36,
>   	.hsync_end = 1080 + 36 + 24,
> 
> ---
> base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
> change-id: 20261109-pro1x-display-pixelclock-8b00f09972fd
> 
> Best regards,
> --
> Dang Huynh <dang.huynh@mainlining.org>

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
