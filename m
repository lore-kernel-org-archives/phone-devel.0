Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576845;
	b=luNORavl/PDuDPDNC4d2BXlHc6VKVGtVXGCQtkpKZbuBPwOexG2eOI5r2tRNr+1OjczY
	 B+2LffMaaqgu85yqArMlPvWPCpQPq49tW9PWiE0WRErrpVX0mHvgPLxvnKjYZBaoSVZxz
	 9vLmYMRO0YD+0emf9Ym8d6J+p3cr8s3o8f2zF7D3smW//L4bpLI2ha3tpxPPLsd8Ud56q
	 +YShpoGBYLDpOlvIQDqydf4uMmqWNXx6z4ON8/8MtQXenIc4d/fyZIm4A+I86NxLtqXFy
	 nVX8qz6JWh5G6j3YOQuJMl3rlGVxtCK6Ay9lP9wBznF9wOsQ+Bt38kV5to+wKFhBY0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576845;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zFTp+CPMsIss6lTPNvAHkLML9VuhGC2onUBQUKaAvGk=;
	b=KOW4maeWwV25uS/8fqFI0hQYZ0e5Pxbu1lodLOx1jSCUsCtAWF0DKRnjfaizV6p5qQ04
	 P/d7amm/BCnp2NoJV9CDTXfEO4HTaVhw+3aU2DBmAnBUsDPhjIZIgXvEY3oGDP+qKPLm+
	 L5cuKwOEFDAMRt3YrnV8AWvHuoSZfIzi+kye6ou4Si7ZqgM9r8EwdTb/H/lwfmiibbyMQ
	 4bDjLTjgb1KFqhV8bGpqh5alEjcF7gcuMygP2Uc79G1SCDt9ZkBWvFxKRIPlrv6+rwbOW
	 x1O9iyoiAcAK9Ge2knkrBB/AcK+yRgQRtMN2j9p6mlLnYRs7xvJYx0xAkZDoU1U5xOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W1nCM3/3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F91C606A32D;
	Fri, 18 Dec 2026 06:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1nCM3/3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E6F71F000D9;
	Fri, 18 Dec 2026 06:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576845;
	bh=zFTp+CPMsIss6lTPNvAHkLML9VuhGC2onUBQUKaAvGk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W1nCM3/3KtgbayjBPfIBDtMXNBDVipZoamBV2iA97xMK1C7NwJqtBO4w9ODK2xFsN
	 RFeQQXdO6NBDd+OjWlwGHyCsnhxiZWeFX53FCB6pbwT2EAdTI4Wd1stYK5hby54NDs
	 CcTf8lfSyknJ511Yw6RSrJXRV1bpKhse/4qOY9261U/2UPGq6sliOSe3qsyTmn3mdV
	 wGDupae/6uAVlBJcVX92z7m7nuSjrBwqxE9WaSGrzB7uxRltdMxdcyAx834cwnaYsN
	 or2+/8OFiw2AM8+ClBlnaI+ugVgL1uuhRu229PAcLIz7PmhxLRqaoqj4FHYE21z0FP
	 aoApIcEUe3l9w==
Date: Fri, 18 Dec 2026 07:54:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jiaxin Yu <jiaxin.yu@mediatek.com>, 
	Shane Chien <shane.chien@mediatek.com>, Chen-Yu Tsai <wenst@chromium.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	bui duc phuc <phucduc.bui@gmail.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
	David Heidelberg <david@ixit.cz>, Stephan Gerhold <stephan@gerhold.net>
Subject: Re: [PATCH v3 07/16] ASoC: dt-bindings: nxp,tfa9865: Add TFA9873 and
 TFA9874
Message-ID: <20261218-spectacular-dove-of-refinement-8c8e19@quoll>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-7-d756b6ec56c3@yahoo.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217-aries-audio-v3-7-d756b6ec56c3@yahoo.com>

On Thu, Dec 17, 2026 at 02:30:16AM +0530, Venkat Yadlapati wrote:
>  description:
> -  The TFA9865 is a mono class-D speaker amplifier with an integrated boost
> -  converter and voltage/current sensing. It is controlled over I2C and
> -  receives audio over I2S/TDM.
> +  The TFA9865, TFA9873 and TFA9874 are mono class-D speaker amplifiers with
> +  an integrated boost converter and voltage/current sensing, and no on-chip
> +  DSP. They are controlled over I2C and receive audio over I2S/TDM. The
> +  board specific settings of the TFA9873 and TFA9874 come from an NXP
> +  container file.
>  
>  allOf:
>    - $ref: dai-common.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: nxp,tfa9865
> +    then:
> +      properties:
> +        firmware-name: false

Please move entire allOf to the bottom, before
additional/unevaluatedProperties.

With this fixed:

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

