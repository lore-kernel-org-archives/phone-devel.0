Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141730;
	b=NOVfhl96o7lrQR+tt+ETF30WWFO+xV/OWj6yegyRDaWjMBDkf7pF79zy+IN01LdYlmiQ
	 QKpGxatSicoDWoK4k9D96mjrdG968IhDBVcTazL9qcLm0BdjyxjpYTDvtN9wi/D7MU+4L
	 Oq1PkTYtfEEurc1PdtUh2Vf1uNJceKZigu1eZZauifHSuxPAXH+4hWaEw4XZS23MsZOI4
	 bRabzMtd2Dxo6nBMdD3f2wv9bj8ob9Wq5WfF1gkBNULHr7YB9bUnXiPTrK1ivZF5w6XU4
	 RfLSJtBfU5jHsgZGCznC5lc5xZeyu/rZiihp19zmyMHnfcrA1alTmsx0mNjXb75Pr4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZvIwN8lP/EGQV8ZXwqSAIqZtMwyWAjQrzttOt8s5BGQ=;
	b=f1iHWNyKBSGwYu5N7SRJBHr6SGVkW3pZnJcnWEwp40VWjJqECP8XhrW8GoY94R8R73uz
	 CbBjedezlr33nJNrHjA5n978AFtoUaPluX/oQ3BpWOwKT/29bH1DegmDMrYMsr06XMK9z
	 9TNBcknDWeWxuDbp9gjVjOy5pa5IcXzY6CFqHE/mGnHS94EtRxyJ7s6+ixuy3IYTaQFMy
	 hwL70D6hsXCxuG+BUbUfuxuB0glM00T8T4Bms4uOJWtmFHsOJ1OXI8PfZqJiD9B//kx20
	 uXgbw955FG6nFApPR0aqu2H5b+vhIUcyPyNHUiA9QV6timDccoVh6Lr7ifs/cuiFykw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IH3wJUfY;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 355C2606A31A
	for <phone-devel@vger.kernel.org>; Tue,  1 Dec 2026 16:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 355C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IH3wJUfY
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3597019ceso221034e87.1
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 08:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796141727; x=1796746527; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZvIwN8lP/EGQV8ZXwqSAIqZtMwyWAjQrzttOt8s5BGQ=;
        b=IH3wJUfYcyEGtKX6Ev8z9T5AyCGpubkdmFCZW8r2nBVLULxSOrcMCUk2QNh3YkR1A9
         ekY4chpNzo4nJ0rkiTqs5Qd87VltoB8KJzQprT7J6iN+2Cjzl0kCdt9NuIyrCi5IXY/V
         xb5s5ENcLYMn9WB0bP+TRKHiA1EP3UIba2OLjflDfYkM78Yjh7mPlBzFoechMg+0Z3Z0
         JPA9p7EBWiP3xFi7T3xP4GtcYc8Tpx02ZSFFFEG+4+m2wY/jTke5azksQpdF00DSCxDZ
         padEm6wdoDn7ks2SnwLJUkrzQuhWJVJ0TirjZ4TqJklGxrCM3LRJsRE/1PAM5IlXTARb
         3p6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141727; x=1796746527;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZvIwN8lP/EGQV8ZXwqSAIqZtMwyWAjQrzttOt8s5BGQ=;
        b=tmO3XDSA25emcHtgEl8NjYREtEmPDB/sdBXTsbpGkiaxkTAaStsKDtHr9Hnw2JXlup
         rSFGBxou8Qa52UW6Z8zmHHuk0dXClQzrgbzlLi69ez4ylS5jY1Mlvma4fXV0xb92xfwT
         PpEVGJ5OBxVjHflocBksldpIVyBA5BO7RZhV0RIpXEdVHuDbI8SGkmwMehS53XA4U89A
         5oqAjSDuDsgGQ5uAKYtSUC9e/g5j7OFzHOTNDqRDpim1n8g4IoofKd4CIZ4tTsAWmVl2
         hzC+SuA25wE7sDXue/rmcdRrTzKS25jZ3ISa14aE1+xM8rQSSAQjCRw18L6blNR9vjRg
         Gogg==
X-Forwarded-Encrypted: i=1; AL+hErFz4Gg8iPOeuEoTqpAcwfFNFwsEbaLUnpvLsbhOA3Apb+Pwqu+TAydVLsx0/xPRM00/zmF/z1BqWskCBA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+rolp37r3KPE+UBLXKinEvqWVmYM2hX/jto22POtt66aquE0NJ
	9bg5be/5+uFYA3T3p3bgGBDM9hLwIatKb5DmR+s54dBnKUI63MPK09SUCjtqJTr+C8s=
X-Gm-Gg: AZFdTZeHSrn5OGRkIfNxeO+t1MsplXLACdwELgoY3L2XmjTYUq+iDw/IxJn00XVqr0E
	g9XIYbc+fyG+T9hyYXfINXIWdsiNMhsNbFqUqEaeexFYs8/3MDTIVp9o3+vjUSNrwUpFyd0FNlt
	QfsdhQ/lw2/GyfdTIXQfwdlUI3UHrdYoVZu7LBiI5VKwxqC8Y0dYyfLeXFSoEwYonXQuUM+ZvJh
	dGYNASaScm3KZxNpABPa54jOVLAv5Nrj8tO+YjzpxBnQJPvQ9dAHzsui9jVg0i6pEDICmFciK67
	VOTdypryuO6X062A4Cqc+ZRnetlkJ/hoRmiBPcYSFCXHK6IaSmwiuPu5YiFOPFJ5Zf73WSjzr4j
	ow+PyaYT74aM633pf/s1VK67x10swrrBDxh5dYMwGSVm9PCLMQfv1jPWoyuF1EqZSqNoVvQO6Oh
	8FRC+G0mGnx36oPMwiivcQ8KCDd2Kx42POW36CcyckIVGyaNWbht/JVoj2g9gUs/0r0GxVTzeyn
	EzsuGwXk3QT/b5VRFMnlYYDG2Og6YUC/v1PBZ+sU+TEADn+jxrmbhoBnsFXrzAxic0Z+e9dkXUG
	SmlECF6v30rgbvgD+bFGzXv7wWIhQwddNJaZStE3Z8M65DtXKMPCrlLDOpGzaCaZMzyPtCMgzfD
	DYIatZw==
X-Received: by 2002:a05:6512:1320:b0:5bf:cf6d:ef1 with SMTP id 2adb3069b0e04-5c1bc5767fdmr13897265e87.0.1796141727367;
        Tue, 01 Dec 2026 08:15:27 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff8bc8sm9295426e87.20.2026.12.01.08.15.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:15:26 -0800 (PST)
Message-ID: <9e468f1d-0744-4670-88a8-bddb3f7fac99@linaro.org>
Date: Tue, 1 Dec 2026 18:15:24 +0200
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
Subject: Re: [PATCH v2 1/2] dt-bindings: media: qcom,sm8650-camss: Fix swapped
 clocks in example
To: Luca Weiss <luca.weiss@fairphone.com>, Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
 <20261201-sm8650-camss-clocks-v2-1-aa78a823751b@fairphone.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261201-sm8650-camss-clocks-v2-1-aa78a823751b@fairphone.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 18:01, Luca Weiss wrote:
> While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
> "csiphy0_timer", the CSI PHYs 1-5 have those swapped around.
> 
> Fix this situation by swapping the clocks around to match.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>   Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml | 10 +++++-----
>   1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml b/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
> index 9c8de722601e..4d9f37915196 100644
> --- a/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
> +++ b/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
> @@ -254,16 +254,16 @@ examples:
>                        <&camcc CAM_CC_CSID_CLK>,
>                        <&camcc CAM_CC_CSIPHY0_CLK>,
>                        <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
> -                     <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY1_CLK>,
> -                     <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
> +                     <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY2_CLK>,
> -                     <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
> +                     <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY3_CLK>,
> -                     <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
> +                     <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY4_CLK>,
> -                     <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
> +                     <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY5_CLK>,
> +                     <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
>                        <&gcc GCC_CAMERA_HF_AXI_CLK>,
>                        <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

Thank you for the fix!

-- 
Best wishes,
Vladimir
