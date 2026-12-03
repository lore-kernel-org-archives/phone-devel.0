Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325741;
	b=J14jmlTaV2hxC4/vK6H5NqOEUm9K5oWXCeaEzsx22jpTO8ReE0vssBSwhwtu8BW38MuD
	 qI/7N2euPrOExYWfUqryBprvq4exLZJnjZg/MDNn4eXNdmTGIXDLAI70t0Tiwg8saRu9l
	 Zge/kD5p/t0vvoNttE1CeePMppLS4LEOJvb6AC+T95Ba52zBwNOCQSGCQ5XFwbSutFLNV
	 U4giYjBK0MW4yIgFVVTyCiASDWSNK6BkjzB/nkPAR+Yl87WmdDAdWX1qKQ2nT48qYRO5Q
	 aVJ/++dqWQsGXuQipdZVAzaNEf5uJMo9tEu+R0TRh6/vNIQkl12hN+HTdN6N1gwdhbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=0Xm/zgML7SNZTqjxAHnxmKa2jvmgWOyQBkGeWEenanQ=;
	b=MdkqyX/J3VzMzpyh4UHS2mMAR0u9ng2Bx8m39W72kd4EEs/nxxSnXAKuDqJzJXTzF5Sv
	 4s9Hhgz+dwKdyPE2oAiRDd67zZ5DcJkr8PJod401NlO2B3Dbung1TOJR83ydKb9857McY
	 cTLKu5MgSoklQHqkMlBG4xaNFfisbaZHEeNBYErXC8VikLRPSJLTquYonI/z+22qFwRpj
	 N21ENbeGVLjd49u01NvTDfngE9CNs5xXDEfXj0mokldHHdfLRdhp6vLsMvD0PRDQ5HZe8
	 yXpXizaqGYgLRkyu+qihiL4PPvDvD0hmQ193bilmYOhpjo+dmX1kq89tLXrYndt8PEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Bs4Al0xh;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2548B606A69D
	for <phone-devel@vger.kernel.org>; Thu,  3 Dec 2026 19:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2548B606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Bs4Al0xh
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb606491faso640865e9.3
        for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 11:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796325739; x=1796930539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Xm/zgML7SNZTqjxAHnxmKa2jvmgWOyQBkGeWEenanQ=;
        b=Bs4Al0xhPHXYTvkDi1wrL4dvWICeBgrmmHSK2aHCh4h53l6dmoVRSn5zOILL7X7DdO
         /n3Dil8kNuN/lcHLSwKF6JOfl+KLz+oe4uGSpjXwxkHWHKz8bonmBQvVYMZT3DvDpg4z
         SkfdxL45NqIYR9f1S0O7Mnv5J0t1iLurCWlLFKYrOqsRognaLWvrQrKjH6Pbmu+cZAUU
         3UQEUOow3RCQqSfL5+wngRn4Lk2r4OLpWQHJ3o8tOabYoW2w5AFpYRzHo8a5FEZqNblw
         JOTz29d6dyANxJ+HRHhhtQEUDN2ACuF2ihclAPjgpnEQ1OOWmEPTjDwnjmNCPBYL9SQ/
         GndQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325739; x=1796930539;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Xm/zgML7SNZTqjxAHnxmKa2jvmgWOyQBkGeWEenanQ=;
        b=DY9DhI8FxEMAVwFK7q/PrP0WWIdXzf4kZiL3H706E7qArpwsuGhFuKGhcSSCrsZU74
         CwN6Ku3g/PWVAG04O8bjERN0AVgu42Nlv/70l5rXv9mAj0Xa1ihtSFNLz29aWmZjrUiw
         XD9Swd7A6iwhrHAbqlA6YVc2P5jXs1zhGiGBL3jvS1XH43IvRU4mcibYUQxexGDTtUhb
         LSvm5qktLeryHWasEdIp8oNl56QEuW0Zo5krWqEazRkuIzInM0Fj5QmOtdNzfBOx+DmG
         wDCRD+hcCQwv1w7RpE+pakgBGL0IOu9MDBb3XOitzO11dvwgiGWVoqdC0kno3wk5hbjI
         aoNg==
X-Forwarded-Encrypted: i=1; AL+hErEDMuVIim0MtczglNDPmAzzROyqT8Pu+J6toYhGIDe8kQyyFiLrVbJRSLjEHqqmyPmwTkDZORdYHkIPQg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/gjRyffkbRPZsSvIHH2WHpt1sdpwNRalLEXIXb0RCRxCt/rVlq
	25sXDof6ZSVFLK7H7itRQNZi7vfWBHgCjHut5OTOC9omFahOIM/5Y5lGTvL07fi9VkI=
X-Gm-Gg: AZFdTZeiF4KWEoXTuWIxHVvMi33zP4vrTMUK+sf5QfZt+HeXNr4IXjzo7OeZjQPChoi
	WS9PcSFa5x2W+mg+zdlJS/L0DXlDHhZK0obMc4dsIR/2qw1Gli6tpq66yHc1wO1ojgLcpS2SkWi
	ZgmgWGvPQNJV7dN3zyScoHwv4pIloEQqlTpYPrINFZYyTzQ9MJm+b+gNqve0l7ewxGu7DjrDz3v
	nyDyOwy8fNyjveQKygGCEdmFszGAKlV+8LLH5TRyUDArsf24THzLABcGTvEkj0M6M0osmhbOtnD
	DgAInAGZCF71lkMhk9+ij/N3c0zA0nmyttWsJ2MBMOv7WzCA6Zrtjo8yXk4UoCo2Nbbgx0n6yP/
	FvoM8FFRVHqPyU6FDDwsUl8JBchyw4USjRtmI+vuVeVO0rFAzJsVuJWT/hDNJH1NDhkBZKqNeqv
	MVSToL6s2sCnBemcPTwYmN3kyPM0ibSbkkUNnj8Zp2oTac56Z9Fco/uoTVkQB8pPfcJMBYr6Evk
	R0NTmXQfr+0M62Fh2vCg0Ey7iPc/RZGCGjoWZBmW1VdkXzK/B4L9XcC8L0BCddS2aMww9nRR2jZ
	HC8w9bZTWif6mzpgXqwnfRUNZTod5WtBqtavxm0B2ac15Hs34MFpUpW2drgr2fW0VoxE5MkprN3
	VgUuZaocsUPv8n15D1OTcQvc0uuAvbg==
X-Received: by 2002:a05:600c:530f:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bb8892a21amr803224065e9.34.1796325739525;
        Thu, 03 Dec 2026 11:22:19 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm113370555e9.0.2026.12.03.11.22.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:22:18 -0800 (PST)
Message-ID: <53498b87-cdbf-4e60-bcc7-20f7e0b2f66c@linaro.org>
Date: Thu, 3 Dec 2026 20:22:17 +0100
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
Subject: Re: [PATCH v2] drm/panel: boe-bf060y8m-aj0: Correct display pixel
 clock
To: Dang Huynh <dang.huynh@mainlining.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sam Ravnborg <sam@ravnborg.org>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org
References: <20261109-pro1x-display-pixelclock-v2-1-670b1eeed6a9@mainlining.org>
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
In-Reply-To: <20261109-pro1x-display-pixelclock-v2-1-670b1eeed6a9@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/8/26 22:51, Dang Huynh wrote:
> The driver has been using the wrong pixel clock ever since it's
> submission.
> 
> The panel is 60Hz, but the mainline driver ran at 165268 Hz
> which is 61Hz and the following formula can confirm this:
> (1080 + 36 + 24 + 96) * (2160 + 16 + 1 + 15) * 61 / 1000
> 
> This causes the touchscreen on the F(x)tec Pro1x to show heavy
> signs of ghost touches, making the touchscreen unusable for
> anything practical.
> 
> After the pixel clock is corrected, the touchscreen no longer show
> any sign of ghost touches.
> 
> Fixes: a19125a28112 ("drm/panel: Add BOE BF060Y8M-AJ0 5.99" AMOLED panel driver")
> Signed-off-by: Dang Huynh <dang.huynh@mainlining.org>
> ---
> Changes in v2:
> - The mentioned "panel" and "ghost touch" is the display unit on the F(x)tec Pro1x. Whoops!
> - Link to v1: https://patch.msgid.link/20261109-pro1x-display-pixelclock-v1-1-c81453fab5e4@mainlining.org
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
