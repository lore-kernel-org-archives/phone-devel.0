Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798320822;
	b=H3NT6Gb1bBJSCGeo/nUhZRJ18RZGFjOVfdhKGhdGmaNypQiNI0UJkf1x5UZYuW2AB8uU
	 52A+ZTqmX/EmE9O5dZPVT94YGVGvKE8wbi5BWDp2nxkhXDbMbEgcAVW8RxBc/+wxubh6Z
	 WffWU19cS1vwtMr89+2MxP3Iz4qwDkc2D+lNXMp5lJLm+yL4Npzskvax+2Ba8LtXD+OY0
	 DHb2S/GrY8AEicAuMja08JpnBOm/tQ8mJ++/jTDjo2lmVwF0liuv/0mrJEIV0N6qgSTOY
	 BJJPYUky0euEMdSZiFO8GI8L5en7mvtBhdVKlpwuaUrB04OQ8E9rgAl8Oz3KkR7EXGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798320822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=;
	b=PKrTPin0mii9KE6WHBIsMbfgD1EA7ukfT8oEIpad+g9fAehNLMs31xwHPErdEhXcUTps
	 6CQ9lIKUSnow/qYoTzKUGLIN6Ztclweehkk4Iv7K+Awk/l+S6GOLzJ71OsJG4LwVZmw1N
	 Am8zO/C9xKco9vdS5PkbFAhDbPn9EwuFLVB4UxbWBPj61D8sHchU10nF90RunUTEb3/9w
	 WIQQTSAnNXz9RmKzRRHNTPNCcym5BCb6wALqdk+4/MsgXEzFzead/dD6BIB6KkFlB/Tqt
	 d9tO+Mn262IaZ7fobElM+97PJcgvswaepDCK51f7QSP79Di47TtCOQ3huOjtE5H7elQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scJYZWXS;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB913606A320
	for <phone-devel@vger.kernel.org>; Sat, 26 Dec 2026 21:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB913606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scJYZWXS
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1d6231bbce7so1383548c88.0
        for <phone-devel@vger.kernel.org>; Sat, 26 Dec 2026 13:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798320821; x=1798925621; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=;
        b=scJYZWXSBOlqpVzs4EAjbXkGpasownwZFzLsvBD/NkgKsrxXVxUgQ/vO1eIwsURXJi
         KStGZyxBxP+ooxx+2VzZhmE0K5MeLOQOLEpCntAXErGD0nGWNYclvVAWV1SBx/493ULt
         +e1XbAuX5NBpsJlRzIM4CDWWzNQEoCi6CY2ckea46tzUoE05cSE4dteLKRDGXB0V5ILF
         +JJZ36DnCpBlc5iTX0yOr+RkmbOmAuYJhdj7LzPmDheREzKpjRjNT4vY/k0eHJDQ8ioU
         +0GpwZEGa/V7uotG4lRExdproFTK9iAhFo95f+2LaPVhPdQH+PaQwCJn3upu2thNtU4+
         CU0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798320821; x=1798925621;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=;
        b=lI1CRoFTg2oV0zAzhQ3AWEtlpWh2bYYzJT1aKIgb6zWNEV/VkGVgRt9xFyWwgEfUtz
         bLWr0BnpXQWIEwjhMP8kSmONrpM+6wbY1g3WpNSQZHbeqGp5oF/Ty40iuERsK4WSjO5x
         58XjPUnWQS9F8IKEfh7vo32mayUEla60d80E5BikfgmCNJwwnu4Qw1S08s0ii5ao2gDP
         x+LdlTsY+7RjAlrtgAPnouf1YRBwYX1llHDe0N1Wxcf1ZHISST8dB/840RE9sFDcxq/C
         WhKu4NULKWsKDNB1v0dEo5l4kEmJdcJrXLNao+zbiE0R7eMADf/BLMHAldtDbjdOYCBo
         sjMg==
X-Forwarded-Encrypted: i=1; AL+hErHa1gxkr6OgbcincjiqeqiTrW0RhR4T3YKSopuxGOnVPSiiNyIgJXOv4cIhKuarHld8D0MCaRKJWP5N+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEz+Q2h9+ILmeEKI/ALHN/c3O26uOSP6JgfYVqK+SPxSrWFD33R
	BlLIWp6ibUXdDZd9jd+ff0Vy64bKfOuJTcXH4tYujsRuL0KD+SGoY9Vs
X-Gm-Gg: AZFdTZfBDtZL4fn5TOqzPW5wlUPs7agvL40DG8YP9GXrcmAm3mSWcAEUooa6c9PXmwQ
	/JlSGSGRhi4qBa3SYPRc1Evlfg10hkj5lf+vSbSQ95jPJ1NT/Lk2cQirg9ltxf76ntxuBskCOm7
	2Tl0YeYqEXT4DjZIn6bj978QwAhqma064+YojnSHPKJb4Yyur6526oAqLJtp7qOwRTSajGrQhAN
	iJ351LudYhvx5hMyBa9eU2iIwfuNgNRAEpTpU0fJHTPmiLJrqP9zclQCbdMyc4M7ZHNw96vKKka
	dS/mzZ8nhhQcHTaa48HSgZfJUmbViOiKO7kPpFAMuxIxEi7yR8/A0MZatRjcXC6zPTD1KCEubcw
	TNmm0T29E45WJWqnZY678pBbVGYzUzN79rf9D2X3SC8Yg2mtHfI35QskvwzCiJhfdpgdmoenSqF
	meR6mdbrNDrUdUd6OWi1DwTu1cNR49Wg/IDAE+AovLDo3IzlFawlzeya5pXLJIHVJmM4mOxDEIo
	4Q7MaZw8ckV+IZ09p/206zttZLDPt62RWMlXfssukjog/wzxdd54wJIw+V5qzSvUh2y/V8TY7S4
	GCQ2E/H+V5SCbzWvmOn2XetwWZCCTrW90Nr63baOrD1gHV0p1GlEK1fGk8RFsINyYsklMEvrOl4
	M2HA0xEkl0xOcCJA=
X-Received: by 2002:a05:7023:c9c6:10b0:1c3:bf29:9e2f with SMTP id a92af1059eb24-1c9b373834dmr16269546c88.3.1798320820868;
        Sat, 26 Dec 2026 13:33:40 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm59249201c88.2.2026.12.26.13.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:33:40 -0800 (PST)
Date: Sat, 26 Dec 2026 13:33:39 -0800
Message-ID: <6fcdd8397a4c5eec22b7ff32a02c39c8@gmail.com>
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
Subject: Re: [PATCH 1/3] dt-bindings: input: mediatek,pmic-keys: Add MT6363
In-Reply-To: <20261213-aries-keys-v1-1-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com> <20261213-aries-keys-v1-1-1ba26a95e838@yahoo.com>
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

Hi Venkat,

On Sun, Dec 13, 2026 at 02:04:19PM +0530, Venkat Yadlapati wrote:
> Add the keys of the MT6363 SPMI PMIC. Their press and release interrupts
> come from the interrupt controller of the PMIC and, unlike on the MT6397
> family, are described in the keys node.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> diff --git a/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml b/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> index 140a862ecfbe..920f6510fb2a 100644
> --- a/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> +++ b/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> @@ -11,6 +11,21 @@ maintainers:
>  
>  allOf:
>    - $ref: input.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          const: mediatek,mt6363-keys
> +    then:
> +      description:
> +        The interrupts of the MT6363 keys come from the interrupt controller
> +        of the SPMI PMIC, and are given in the keys node.
> +      required:
> +        - interrupts
> +        - interrupt-names
> +    else:
> +      properties:
> +        interrupts: false
> +        interrupt-names: false

Why put interrupts on the parent keys node instead of reusing
"interrupts" and "interrupt-names" that patternProperties already
defines on each child key node? Right now MT6363 allows interrupts in
both places even though the driver only checks the parent. Looking them
up on the child node first with of_irq_get_byname() and falling back to
platform_get_irq_byname() would match the existing schema and avoid the
unpaired 3-interrupt gap below.

> @@ -31,12 +46,25 @@ properties:
>            - mediatek,mt6357-keys
>            - mediatek,mt6358-keys
>            - mediatek,mt6359-keys
> +          - mediatek,mt6363-keys
>            - mediatek,mt6397-keys
>        - items:
>            - enum:
>                - mediatek,mt6365-keys
>            - const: mediatek,mt6359-keys
>  
> +  interrupts:
> +    minItems: 2
> +    maxItems: 4
> +
> +  interrupt-names:
> +    minItems: 2
> +    items:
> +      - const: powerkey
> +      - const: powerkey_r
> +      - const: homekey
> +      - const: homekey_r

If DT maintainers prefer keeping these on the parent node for MT6363,
then child-node interrupts should be forbidden for MT6363 and this needs
to reject a 3-interrupt configuration.

We will also need to coordinate with Angelo's SPMI MFD series once v13
is posted so the keys child node is described in mediatek,mt6363.yaml.

Thanks.

-- 
Dmitry
