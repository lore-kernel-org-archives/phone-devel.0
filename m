Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294145;
	b=uJNA2h/GalJQu32M5odoKTp4L2/NcCnOJZ73gZMoGmC7W7Syh+obg4R4mVgrbz9eRFkq
	 gPh5Zt3SBEw9VXSqoEft3f62jPAGBofQt6OHVHuyhwsSj7ekaxN7GTVPwRoYpSdQUKjAT
	 211CaDQO9esGKk5cfmQ9jHSFqha0VZ0KMxkvmmUKYwj2cTJ636mQ6eHJTvI3222tuKkZ0
	 5lrizkxcH70aiExXADhMmCwnfHqad+m/5zQAhxuv50EMWMqkXVEYUaiSGjPSUOkl1pKRU
	 Y7gaRld+yW10GyLqX9eqmqL3AlxSaKk84vcNscg0spJzfO2PSyvZ/Ic45xBZsmIO3rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=gfIDk4zqt5/xD5Fhi3fDGFyNOtWLQnZjWWo+OWQKz8g=;
	b=eFFsNqkUhRhkIIIHfIiVCF6+5ELnLvCMtXkv92JwTPMGHgaRftQSGQg5hHbqtpZQ7T1P
	 t5BsBT1X4CR5pRJMmrZ6/8IHqKLBtBpMRXqNsiuHIJKXBtXrlq6SsHp6DtoCEcRByT2Qc
	 3gufkrzqWZ32b4CMJ5+vRNQfDOYYuSseLGW8ItqgIdl4lsWlHdhsspAXIEcavfygbSsBo
	 27pMtM6wrOQCfnMLUx40hjyJ1WCb6MiMxdXy6UDhD4D/ZHmmbeFcAgzNKehoxgZ6J2qIf
	 VPdCSnPN+Q7oJWVfD0PNcg19CIYCPIIHc71VYBkk+IOEFBJfhdE+BgQIxImDJD4hiCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XZeiyFcP;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05AE606A32F
	for <phone-devel@vger.kernel.org>; Thu,  3 Dec 2026 10:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D05AE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XZeiyFcP
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so78016205e9.2
        for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 02:35:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796294143; x=1796898943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gfIDk4zqt5/xD5Fhi3fDGFyNOtWLQnZjWWo+OWQKz8g=;
        b=XZeiyFcPwbdapTRP1MxYGe/oHPt8Y8EfrHgXRr1108nApKuKt2HoLMpNUPp5QOiErB
         FpJDI4oYITPCvE7HBbgjxPp6lxq8CwPycbROryE+WhGnva8GoYi/vn7DEulGB+l621Th
         SwN4k05FG2u7wzai65+fGVoypfy0/TSU1pKDbAvzz8ALBkxTgivJmUVpL9zuIryzA+ob
         bbLkqUA5BTUyCVVVnWtq5HvISUMxrE8WxqjPO3d9Pwq8ENC5shyQ/zmHX8ZOgdfJc/49
         7BzITRQtEfjsB+ttbqhcTJZxK6E8Y55H0J8IfPQJbR0Om+8cxU8GVx9j0qzzCvFZJLVF
         tm7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294143; x=1796898943;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gfIDk4zqt5/xD5Fhi3fDGFyNOtWLQnZjWWo+OWQKz8g=;
        b=Ay26a8MGP0DWM5EKO3ECPabBaI7VT8PngZT3tbn7huxrEVm836K8PU2Q9sndrdyGWQ
         EOlS9Rfc5XLKBUf1UaDns91QSuj3vRUwMg/1nzqmlvBsDL2STmasTcI/2nwmQuD9QrK1
         hywL2GmHrNw+zQW4S4dRSWo0zmZ3Ct1vBHG72YlE01c6LuX21uG1oD7Me0YsJWL4vEh6
         u2fxZPiuL9LhjgyXp+xAow3z3nLjRvr0N0Mr4LeSFJUMGynxZI2yKrBrmM1v5yu0E1yN
         Z3+dnfEnoxzTMkIAd0QEvShf2m9b8Frcm/7bZp/K7DRB8BHpeAG6h7Oo2VfsN6SdIzeO
         YelQ==
X-Forwarded-Encrypted: i=1; AL+hErHGLJbVrDOpDGhMwe0a41vhllL4gqMkSKnIWlImhrdy3MoRcyGiSdiB5+qD9B3728rLeZcI1diDgVvW/Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9gESarOSTw1c8ue1Oh6Eu6CTD6cPL5pU3rxQ2V6BYmzlHkSjq2
	oz9fI4XG6lIpfpW5e6ZT8PwarGLDOLbMzo2XXqRwo8Winn+IQ2mfkLTi7xsEpQ3+OMs=
X-Gm-Gg: AZFdTZedGA3LVsg3c1lR4N+45OFWaJuO7UaSyOBR7SB428d7sGq23ANwD3Ib8RQ7/VU
	IrJc7mvWTMUDfUjRQVL3wa29l49qa+0dQrOwAljl21LtJcaTsqcxlzqvVjphCz/OSfnCxeuagrp
	FH2PxHKlcssJkphwHH9z1eXIN7xdPshO+5hRutA3DoBQYgCpVUPL/pifW3ySybPofuA6GC17PDS
	e42N4cRQYAZdCJl7otlQOt0yy1y5cIy9NeYnHf4bhTGfkQ4HTor0kdexAjQmpSJlOCfT3ZKRI1R
	T3/OnP/a7u4SJUB15jWfAjb7c8/bK/u8pIjR12pI+1PUQL0TAFaIMSmYqqzqSWzAgwUrzUCrlWx
	j8KQd6qRZco3KGF73Gv3Vhrw8C1utz9ihIYc2rEjNuEQrRvuLddPUrk+CiLs2USSsId0wR5BoUR
	VktEuOPyxR3vY8qDzp5dht2iyGQvbaXj2nNNNYcbJnxO7LwfWXmk5ojGKUJekR9/wSjn4XrzmTb
	qn0nRiWaLWVfTuZ2RRS5h3cotgX3uWvNE4H0wV8EMd38afGjPIO7JlVgmzo6p9b46Aq/uidgY0K
	VVymlutMRmlF87DNpQOC4rER4xoI1zJh/3nyi7FdhAxjsBeMhHyXvcT4DSDvRlsOrVSXgw+2FVz
	Pgkkfg48=
X-Received: by 2002:a05:600c:37c9:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bb887fe7f7mr726321265e9.5.1796294143080;
        Thu, 03 Dec 2026 02:35:43 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm70252125e9.2.2026.12.03.02.35.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:35:42 -0800 (PST)
Message-ID: <13d4ebe3-6ccb-414d-8401-93411077b71a@linaro.org>
Date: Thu, 3 Dec 2026 11:35:41 +0100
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
Subject: Re: [PATCH v3 3/5] drm/panel: lg-sw43408: split enable/disable from
 prepare/unprepare
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Casey Connolly <casey.connolly@linaro.org>,
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Jessica Zhang <jesszhan0024@gmail.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maxime Ripard <mripard@kernel.org>, Rob Herring <robh@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, Sumit Semwal <sumit.semwal@linaro.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Vinod Koul <vkoul@kernel.org>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org
References: <20261125-fix-blueline-panel-v3-0-914b4a30b73e@ixit.cz>
 <20261125-fix-blueline-panel-v3-3-914b4a30b73e@ixit.cz>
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
In-Reply-To: <20261125-fix-blueline-panel-v3-3-914b4a30b73e@ixit.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 14:08, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Separate display blanking (enable/disable) from panel power sequencing
> (prepare/unprepare), matching DRM panel conventions and other SDM845
> AMOLED panel drivers:
> 
> - Move MIPI_DCS_SET_DISPLAY_OFF, MIPI_DCS_ENTER_SLEEP_MODE, and the
>    100 ms sleep into sw43408_disable(), leaving sw43408_unprepare() to
>    handle panel power-down.
> - Move MIPI_DCS_SET_DISPLAY_ON and the 50 ms delay into sw43408_enable().
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>   drivers/gpu/drm/panel/panel-lg-sw43408.c | 32 +++++++++++++++++++++++---------
>   1 file changed, 23 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-lg-sw43408.c b/drivers/gpu/drm/panel/panel-lg-sw43408.c
> index 7f7d7b6b17f61..7123ad18744cf 100644
> --- a/drivers/gpu/drm/panel/panel-lg-sw43408.c
> +++ b/drivers/gpu/drm/panel/panel-lg-sw43408.c
> @@ -38,33 +38,38 @@ struct sw43408_panel {
>   	struct drm_dsc_config dsc;
>   };
>   
>   static inline struct sw43408_panel *to_panel_info(struct drm_panel *panel)
>   {
>   	return container_of(panel, struct sw43408_panel, base);
>   }
>   
> -static int sw43408_unprepare(struct drm_panel *panel)
> +static int sw43408_disable(struct drm_panel *panel)
>   {
>   	struct sw43408_panel *sw43408 = to_panel_info(panel);
>   	struct mipi_dsi_multi_context ctx = { .dsi = sw43408->link };
> -	int ret;
>   
>   	mipi_dsi_dcs_set_display_off_multi(&ctx);
>   
>   	mipi_dsi_dcs_enter_sleep_mode_multi(&ctx);
>   
>   	mipi_dsi_msleep(&ctx, 100);
>   
> -	gpiod_set_value(sw43408->reset_gpio, 1);
> +	return ctx.accum_err;
> +}
> +
> +static int sw43408_unprepare(struct drm_panel *panel)
> +{
> +	struct sw43408_panel *sw43408 = to_panel_info(panel);
>   
> -	ret = regulator_bulk_disable(ARRAY_SIZE(sw43408_supplies), sw43408->supplies);
> +	gpiod_set_value(sw43408->reset_gpio, 1);
>   
> -	return ret ? : ctx.accum_err;
> +	return regulator_bulk_disable(ARRAY_SIZE(sw43408_supplies),
> +				      sw43408->supplies);
>   }
>   
>   static int sw43408_program(struct drm_panel *panel)
>   {
>   	struct sw43408_panel *sw43408 = to_panel_info(panel);
>   	struct mipi_dsi_multi_context ctx = { .dsi = sw43408->link };
>   	struct drm_dsc_picture_parameter_set pps;
>   
> @@ -97,20 +102,16 @@ static int sw43408_program(struct drm_panel *panel)
>   			       0x00, 0x00, 0x00, 0x19, 0x19, 0x19, 0x19, 0x19,
>   			       0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19,
>   			       0x16, 0x16);
>   	mipi_dsi_dcs_write_seq_multi(&ctx, 0xcb, 0x80, 0x5c, 0x07, 0x03, 0x28);
>   	mipi_dsi_dcs_write_seq_multi(&ctx, 0xc0, 0x02, 0x02, 0x0f);
>   	mipi_dsi_dcs_write_seq_multi(&ctx, 0x55, 0x04, 0x61, 0xdb, 0x04, 0x70, 0xdb);
>   	mipi_dsi_dcs_write_seq_multi(&ctx, 0xb0, 0xca);
>   
> -	mipi_dsi_dcs_set_display_on_multi(&ctx);
> -
> -	mipi_dsi_msleep(&ctx, 50);
> -
>   	sw43408->link->mode_flags &= ~MIPI_DSI_MODE_LPM;
>   
>   	drm_dsc_pps_payload_pack(&pps, sw43408->link->dsc);
>   
>   	mipi_dsi_picture_parameter_set_multi(&ctx, &pps);
>   
>   	sw43408->link->mode_flags |= MIPI_DSI_MODE_LPM;
>   
> @@ -119,16 +120,27 @@ static int sw43408_program(struct drm_panel *panel)
>   	 * PPS 1 if pps_identifier is 0
>   	 * PPS 2 if pps_identifier is 1
>   	 */
>   	mipi_dsi_compression_mode_ext_multi(&ctx, true,
>   					    MIPI_DSI_COMPRESSION_DSC, 1);
>   	return ctx.accum_err;
>   }
>   
> +static int sw43408_enable(struct drm_panel *panel)
> +{
> +	struct sw43408_panel *sw43408 = to_panel_info(panel);
> +	struct mipi_dsi_multi_context ctx = { .dsi = sw43408->link };
> +
> +	mipi_dsi_dcs_set_display_on_multi(&ctx);
> +	mipi_dsi_msleep(&ctx, 50);
> +
> +	return ctx.accum_err;
> +}
> +
>   static void sw43408_reset(struct sw43408_panel *ctx)
>   {
>   	gpiod_set_value(ctx->reset_gpio, 0);
>   	usleep_range(9000, 10000);
>   	gpiod_set_value(ctx->reset_gpio, 1);
>   	usleep_range(1000, 2000);
>   	gpiod_set_value(ctx->reset_gpio, 0);
>   	usleep_range(9000, 10000);
> @@ -217,18 +229,20 @@ static int sw43408_backlight_init(struct sw43408_panel *ctx)
>   	if (IS_ERR(ctx->base.backlight))
>   		return dev_err_probe(dev, PTR_ERR(ctx->base.backlight),
>   				     "Failed to create backlight\n");
>   
>   	return 0;
>   }
>   
>   static const struct drm_panel_funcs sw43408_funcs = {
> +	.disable = sw43408_disable,
>   	.unprepare = sw43408_unprepare,
>   	.prepare = sw43408_prepare,
> +	.enable = sw43408_enable,
>   	.get_modes = sw43408_get_modes,
>   };
>   
>   static const struct of_device_id sw43408_of_match[] = {
>   	{ .compatible = "lg,sw43408", }, /* legacy */
>   	{ .compatible = "lg,sw43408-lh546wf1-ed01", },
>   	{ /* sentinel */ }
>   };
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
