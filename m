Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321289;
	b=HfjN8S/DoFMrniiIM8aqU+O+il8ivHadUU65JrYWaKB4aG/iEyQynA0Xnj5/n3zq82zC
	 LF+aRZk5NnY6v6x20Y0EuUe7Dy3yrAYPBwaKpdYyOczKntyC4xI2QBPFUsLzd38Q9enQo
	 t+nvd7W46bK5ZjftrcMSXI9XJ/2vWuq3UQeLbWPIJLk7YUvYTMky8Cm71QoqwMiEYVaDu
	 OjQ7mH4H0Uf9ysyAFt9QLneWeltZk0tiuLDECnd4j7xmHhHtM8btCG11d6fDZ40yH5KRX
	 JUNwKNVftsfrOUtzzF9+H25KBxQKB2re07KDf7cMIcli9J8nrWmSzfGzXNmoyxBTy+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=6RGJXeuBTy34FbY/4es4GLetQLzSOWRUFYDPJ15LY58=;
	b=tm4s2gp2gLgtEtwuHEVvQyUf4Ha2kuxT/uYlyVlFVymZVkKrR6iWMeV8tvpYO+AlLmbP
	 81SKFaqZwE7HJxF7XBOSTtjVqChJvfVlnumjnsYgvi1UCEC7iD+X6Mz5Q4CaZ/m+11rr8
	 sWzgEm1NRdjylkripvTw8ZC71+8pJvPKbcmGPjdlHEELIWlPh0qBtiLQ4EX77o3Qsg9fU
	 p85RntS7rG1bEAVice+VA0/aywnMedCmdeDzSTm2f51NNKvQFeos3j9AQNsZcidenNWJK
	 a3+ZpTU6hwUVeyBT3TBBYyZS71ehvmL/jJW6pyMUzG9ZssJxzbUBYqvKXxiXsss2fug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsiPdcQg;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D7D606A32D
	for <phone-devel@vger.kernel.org>; Sat, 26 Dec 2026 21:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D7D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsiPdcQg
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1d46385cc95so1053359c88.0
        for <phone-devel@vger.kernel.org>; Sat, 26 Dec 2026 13:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321288; x=1798926088; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6RGJXeuBTy34FbY/4es4GLetQLzSOWRUFYDPJ15LY58=;
        b=bsiPdcQgrUO2cx30wZSWT1ZkDiHArV0gnAFBmxpby2PQBlpAvJwj+6gIe6bwz+t2D/
         kJBay0O3mQ81CWg9X80XsyEl31ocnaCGTlc/zhxdyrKUhC1VtY/QHjzjJEOYudosK/L6
         c2ZYAqL1c9ASrk9c5roKGK3sECGnUPftQWVAmVjdo7tZXsIZndaB7gUFLc+o1ukEsDXi
         zRnOOJGBU6w+xpIJp3P3aFdfgyuHIz8SSfoGVYc4zsP70qt+MKFi4g4Qmo2aFNZ2jvm0
         cW4DJkvTXVYTmvSegUd868DR/i9kO2KVMG4U16px1GeFLYYXaUkO3YnX6vSYzX94lmzR
         rA2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321288; x=1798926088;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6RGJXeuBTy34FbY/4es4GLetQLzSOWRUFYDPJ15LY58=;
        b=ZF0F85BfFINbFdojGAo6+U9qR8HZcPSObuDx+LsgzMSFefnr6cwo1ZgQhpRiVunBHo
         KlvfG12a9FxV/SP2YSt5yejSyKBUPTFpbukgTQJK3RPCe6DodI6gZ2szXtdi/ES//5aW
         9Zh+Y9l5VJJKa0coWyI9hPWHn2cI1C/bVm9QfHhcHTsotQOc5iGvQUxt7pMcjNy96c9n
         ka1dz/zZIge6yP9WF41WjNcjodMYk34ugm0CecV6DxOkc2GmM+j/EETQKEOeoh/fTITs
         YJ0fVU82GGwVRH2NFWbDLbIsa5jGoF//7dUN2+ax35ktaikh2bAD+Qd7DTFJXPf8mFk5
         moAg==
X-Forwarded-Encrypted: i=1; AL+hErHASJQh77s0AhjITiwytyx89JM9mGXvXvtSACuJfhdiTmdWj+iAhXpaFplrhe67pqogO8mD/Lqw6m71lQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHvO4lFfImwT2rO1TcKUra8puAd9Sdyf8KAi+DHcslKTw5H9ZZJ
	ETPS128QNSJdr0uFRdvDvwYV1bAlOiswcS3G1YMstzLsJ9PKd5Dtebx+
X-Gm-Gg: AZFdTZcnRj6POJivwBFbOAt4JJg+RHd33rwWqbKiHyrpznHFxW7lC3FqXlycw6YXulo
	Lmxbk2w/Ah8lbBHpl0pos0D+zP+01z7Lo6JtOI/dxkbE7ypGxIuqiOCANwQmsxhWpU04sNWQJ0w
	Zhzj6lmvKSWaOBFn+E3WQRQDkYTb1DEBhPfknzgJQitOFgJUiWJofBgm9n4832Mi6LoIZn+r69g
	gU7os/pWdfD2Dw35/jRhSwgljhsKoH3aVUpJR2u4dCwE3taGTXNY2MWNnujYLQzepSqY0EQdhHY
	4WtqwQUWdDR47+zmlKrGMUerg1yHc4zXeQltMVU6QeYyE708PobmWt+burB3voi/oampC5orBfo
	/nzV4S58V1qniolNWcdYjB5Qlh4PF+b65Hn1a9xkXWmt0pYJP4gxdX7TdcN0QsZppouR78cJwlc
	8QYmh+K8GMk71vc7tuzkKy2mXMc0fii/rSL04zUpJfSofAC6N8SmhFGPRQJngWgCTJQfEWbEGRn
	Hlm+U/NsKJqMtyagi6DHdoWPfoYna1GBkYigFM2DEGPBgQgXYW/5lBwqAT3NNu0TdEM6QCIW0Y/
	wwo66rSKn+pqtrplkMB8S7HHWJPb3mV78+3zUvtv7dp/P76iO5OCRDBLVB7fhtLOR0AmW+Ywu6e
	IAunM6OIIbGtKCl5y42H3Vu+Y3zzWWl5X1bU=
X-Received: by 2002:a05:701a:6954:20b0:1c4:eeca:e052 with SMTP id a92af1059eb24-1c9b76f9530mr14898589c88.8.1798321287875;
        Sat, 26 Dec 2026 13:41:27 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm72724891c88.0.2026.12.26.13.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:41:27 -0800 (PST)
Date: Sat, 26 Dec 2026 13:41:27 -0800
Message-ID: <4751d3bfda711bf1ec2727368e5469f3@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chen Zhong <chen.zhong@mediatek.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 3/3] Input: mtk-pmic-keys - Add MT6363
In-Reply-To: <20261213-aries-keys-v1-3-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com> <20261213-aries-keys-v1-3-1ba26a95e838@yahoo.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Sun, Dec 13, 2026 at 02:04:21PM +0530, Venkat Yadlapati wrote:
> Add the keys of the MT6363 SPMI PMIC. Its parent is a plain regmap
> device rather than an MT6397 MFD. The long press reset is configured by
> the bootloader and left alone.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keyboard/mtk-pmic-keys.c
> index 401e7143185e..a2541851cb19 100644
> --- a/drivers/input/keyboard/mtk-pmic-keys.c
> +++ b/drivers/input/keyboard/mtk-pmic-keys.c
> @@ -56,6 +56,7 @@ struct mtk_pmic_regs {
>  	u32 pmic_rst_reg;
>  	u32 rst_lprst_mask; /* Long-press reset timeout bitmask */
>  	bool key_release_irq;
> +	bool parent_regmap; /* the parent is a plain regmap device, not an MT6397 MFD */
>  };
...
> @@ -134,6 +135,23 @@ static const struct mtk_pmic_regs mt6359_regs = {
>  	.key_release_irq = true,
>  };
>  
> +/*
> + * MT6363 (SPMI): long-press reset is configured by the bootloader in
> + * STRUP_CON11/12 and left alone (pmic_rst_reg = 0).
> + */
> +#define MT6363_TOPSTATUS		0x1e
> +
> +static const struct mtk_pmic_regs mt6363_regs = {
> +	.keys_regs[MTK_PMIC_PWRKEY_INDEX] =
> +		MTK_PMIC_KEYS_REGS(MT6363_TOPSTATUS,
> +				   0x2, 0, 0, 0),
> +	.keys_regs[MTK_PMIC_HOMEKEY_INDEX] =
> +		MTK_PMIC_KEYS_REGS(MT6363_TOPSTATUS,
> +				   0x8, 0, 0, 0),
> +	.key_release_irq = true,
> +	.parent_regmap = true,
> +};

Leaving intsel_reg and intsel_mask as 0 still causes
mtk_pmic_key_setup() to call regmap_update_bits() on register 0x0, and
_regmap_update_bits() reads the register even when mask is 0. Guard that
call with "if (info->regs->intsel_mask)".

Move MT6363_TOPSTATUS to the top of the file, or pull it from the
MT6363 registers header once the MFD series lands.

...
> @@ -348,8 +372,13 @@ static int mtk_pmic_keys_probe(struct platform_device *pdev)
>  		return -ENOMEM;
>  
>  	keys->dev = &pdev->dev;
> -	keys->regmap = pmic_chip->regmap;
>  	mtk_pmic_regs = of_id->data;
> +	if (mtk_pmic_regs->parent_regmap)
> +		keys->regmap = dev_get_regmap(pdev->dev.parent, NULL);
> +	else
> +		keys->regmap = pmic_chip->regmap;
> +	if (!keys->regmap)
> +		return -ENODEV;

We do not need parent_regmap or struct mt6397_chip at all here.
mt6397_probe() gets its regmap from its own parent, so trying
dev_get_regmap() on pdev->dev.parent and falling back to
pdev->dev.parent->parent works for both SPMI and PMIC wrapper devices
and lets us drop linux/mfd/mt6397/core.h too.

Kconfig dependencies need to be updated to allow selecting this driver
on SPMI-only systems.

mtk_pmic_key_setup() hardcodes IRQF_ONESHOT | IRQF_TRIGGER_HIGH,
overriding DT trigger flags on MT6363. Existing irqchips do not
implement irq_set_type(), so pass just IRQF_ONESHOT.

Please respin once Angelo's SPMI MFD v13 lands or settles on the IRQ
handling.

Thanks.

-- 
Dmitry
