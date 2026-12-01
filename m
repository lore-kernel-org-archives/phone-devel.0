Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134311;
	b=lgO80Uf2l7gvLDP5Nl1aH9wE4j6bkzJGYPqZA+X9o8xrDivj0oPwfUwMKyrefrJtVBk9
	 KbQjNB3v88AoLbuP/0eNzTLLUhqLJcPh0X9yZkO255huJpLobzKo/UUqbULDL1UK34+fJ
	 lQhNEcXfpKqEM94iv6LUOiLJc/Zyv9fBU0p3zPMn0pe9I7iZeADuxJHuD/e+bx7JYoTQv
	 zrA9w5k/2mNuD9zEQt4FMFBI8Gglbo1FHqvkQh9TQhygn4Juea17kpdFSYv+gYz9bsc32
	 SohHv2TQeVcd7A8LJk5is5qeL9HWGbbehPVpBrbSAtqD3duB/ZR6EVyw757UxriNxGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=e/TtCqOzzxt33oEmmL9BR4O4En2inD4NDi2bmfcHOBc=;
	b=Bbsfe/nc9JPK6K4zN6FUrIjUDskjj1u3OfBw0djhY5XvABjInTrrLhPfHoK269bxwOn0
	 /tJftzLNW7L8Xml7T8niZdjHtqNmF735qherYlEcjlgOzoeIxo5Z4qz3Wek3OmBWil7v0
	 yx+QW4hhbBilvpa5X9zCU+fGmBe4BY9/VSZCoWPUsFesc2PlgqO/ffFmImGCWCvCcUhlm
	 tp+w4U4d1MUCQEqXP/QrAaMM5eJ9kRTPJPmZVXTbcd3BJL/dFgLW9cPcy5yJ6An49w/Dv
	 rTnxRpOUpvrZgm1tqTGa3rH7GUM/cH9RdN6f/wx1/PetN9wyy0vtN5WQvkoY0RNNtBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="vASr3Fq/";
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1958606A680
	for <phone-devel@vger.kernel.org>; Tue,  1 Dec 2026 14:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1958606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vASr3Fq/
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c335ff4666so458180e87.2
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 06:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796134309; x=1796739109; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e/TtCqOzzxt33oEmmL9BR4O4En2inD4NDi2bmfcHOBc=;
        b=vASr3Fq/c8gc64U2iHco0C76V1uB+VxfOA6Tt+fzulccoTwWjBfFQK5syx7PSleFO2
         56nzPCmd2kNh5osAROLdcuNhXZdkVxrrVUn+wTHpCCwp9ToW3N1CyxofupEtgIITeHh4
         dElWcbyRnFGt4SLcM1+kc+rGvRbHMwThsWawfiCx6HnKITa0PWYfC3GqQcBIRJyv+dwn
         SXajyb8mvTSDOTyXsx3xtL7iKbW28m9SHNuMFbQlm9Uk9qIC1Tqmq/+csdUhNn4LDOTU
         CV5Oa95lEj3NaLz2jFNtGC3H0VVI6dY1BWbtRTPaZHqSLaSS09+ZtxqdjyvoCuO9kUNG
         e5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134309; x=1796739109;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e/TtCqOzzxt33oEmmL9BR4O4En2inD4NDi2bmfcHOBc=;
        b=BxzIeNbPdqiCAFr32dOs1oFDWmZzydYJNXqoJlqcL56L3B8Eg8sl9PSj829SIJsSPh
         OOXNRdzwPLGmo1dSP76sZYe9OQLaBVASKyV6kh5TF1sw/6+zS7GJNEhQ9vs8bjtJ90RX
         XzRXnQMBlqAOQ99sPdfeEacUtSJ0WXHaXe4nfVsO6yfMt7JOf3KJQ7I44dNSD2tCgnUV
         VAdqHXwJ02eh4ykTpz0XhIScnzicVrYmJV3HXl+Sr1ecqZzN1L8DlQNe+KKf2CqZQEUA
         5D7ZS/Am7dcxmy0+lZUmIAbFdbiwOCGsxWssKP4m6HMsvL0DRXdVSIk6Kon08XsuNvck
         oWyw==
X-Forwarded-Encrypted: i=1; AL+hErFCE5FHL4aITONuzx13oB8N+gZSLwI3JdwVf5L5nJQ3YULfmPwxW8s2T1F9RG5GMgk99Y5XH2olptPofA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8kBzSeak7qiY6geUPWkfPNOID2HlZjvn9A7n5uM7hGXFW3Ttjh
	tcXDNa4ITeZFa9wYd4bQTE5Vw/9I2sR+zjA6YkvzxqXJFkDp65KRgaqzz6EE32ztlZgVWja2R9g
	2Qeat93c=
X-Gm-Gg: AZFdTZc3oS4FE+zby3a5c8tYZOOkBfI/XTl0ccotNPd6v5bkZ9zx/pli4cctBaCvrnJ
	wNCbwJezfw0dzNrj6QHUM089sNUXhoH/xahHTj0AAajvcXBlaY7l+7HYoFbo66moaeS2/lOmvU4
	MkbXsMP/JflOz7YhHTTPNI9Cs7rd4ShgJMc6TMYibvODvIJhEbRPmdsVlsheF6UFtnvscJr6onz
	7zW/J3BC+gBvhnmDJwuqXJcYkpPCYSZyeWG8HzhhhJqn8gV1YiieWDnrwZygGzHxKuGYoQHItgv
	d4SU98roJDsGjET0f4ROTfXDo9nm1VuEt7JFGHXJl3kMHKAYCaNVUVCqxhMP2S6jbJJPxOOvsvM
	GSseAP31YSvpntcbN0vAOO8U5qpanZM05ue9lNWfGETtv/dgP0gk5eP6vPIuIuxLyh7rN8uObZF
	4DGAow2fdyXNyKz9uKAEkvU7wbNGsDa8x0r/ppOtzW56ZYeyrAQMi8ocZ/8voe2Mvo8ptBEEqGF
	KBz+nIejlSjWSOcr1ho9u2e7dzxCGqvXBXz+xalZs1+DXEz3qBwlxIIoVZDBAN3vLQljZQVeg/p
	mCfxyDKzCcQA8zF5HUmY7KmAn9MzyAOA7ZeufE+0KUxpDp6wdCimW/5nh/gzmWDoaNLKDmYM73y
	EY+ec9w==
X-Received: by 2002:a05:6512:1048:b0:5c1:4e17:1ed6 with SMTP id 2adb3069b0e04-5c1bc80fd9cmr11475576e87.6.1796134308969;
        Tue, 01 Dec 2026 06:11:48 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcf3392fsm9280880e87.9.2026.12.01.06.11.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:11:48 -0800 (PST)
Message-ID: <76e8da6b-5df1-4464-b831-eee5b7e13068@linaro.org>
Date: Tue, 1 Dec 2026 16:11:42 +0200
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY &
 CSI*PHYTIMER clocks
To: Luca Weiss <luca.weiss@fairphone.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Luca.

On 12/1/26 13:09, Luca Weiss wrote:
> While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
> "csiphy0_timer", the CSI PHYs 1-5 have those swapped around.
> 
> Fix this situation by swapping the clocks around to match.
> 
> Found by manual code review. Since in the current camss driver both
> clocks get the same rate set, I don't expect any changes in behavior.
> 
> Fixes: e8560ac937d9 ("arm64: dts: qcom: sm8650: Add CAMSS device tree node")
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
> Not tested on a device.
> ---
>   arch/arm64/boot/dts/qcom/sm8650.dtsi | 10 +++++-----
>   1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
> index 86fbb0fd6472..bb771c95c3bc 100644
> --- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
> @@ -5492,16 +5492,16 @@ camss: isp@acb6000 {
>   				 <&camcc CAM_CC_CSID_CLK>,
>   				 <&camcc CAM_CC_CSIPHY0_CLK>,
>   				 <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
> -				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSIPHY1_CLK>,
> -				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
> +				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSIPHY2_CLK>,
> -				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
> +				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSIPHY3_CLK>,
> -				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
> +				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSIPHY4_CLK>,
> -				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
> +				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSIPHY5_CLK>,
> +				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
>   				 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
>   				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
>   				 <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

Thank you for finding and fixing it. Fortunately both clocks are
enabled/disabled together, and the issue has no impact in runtime,
anyway it has to be fixed, and also the example in the dt binding
docs: Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml

-- 
Best wishes,
Vladimir
