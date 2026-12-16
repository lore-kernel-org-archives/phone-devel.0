Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439072;
	b=29N6/wIVAd6w3rwbXRL0zkpbMfwPyNA/EOy6V08EdFwvYW0+7K8WmoVpKi6MfRHg6Mzt
	 etR6wqepwDEB9FD/xmSlNXdu+1ZoSATsimGu6cnMY9eDKnXh+2pLCIybiSUYRI2jy3gPC
	 TZ/nc0amnYnZkBX2aVaPBky1J97uSgiYQCgDuQDpt2ny1aXBgahBYNie8mbhfV5pWTUXT
	 rdJahV4yEU9/LRY2cdA/FF+fhTfvEEQDylsRlyID8YZwWrP3NNlmMmKsWFRTp7B+WZ0bV
	 TK7Y5gGR9JmE4K3KYYH3Sd1zy/00qC/RMtg5G4PSIpndHkknChFbJXtHdBSwzO+3k6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
	b=UD3JK1exjXDXJ8sOx2Chdmj4ez8oUugfi3n7J2JYqY4DVjWmrpizw4V6qOfFcL+vP9v3
	 nE90e91Rl98jT3s33e+7i7ZQt/l8e3AeW2RJe1wwUcdP1kbC51MVI+PIncFl0xAWvlWS1
	 tnL7OyW3Mcb4OhKcaZnBvTFxDlC3GfmPf+D20Kv0PmnikfOedr4+N9bCbjf7qzIVXBzQR
	 4hANQTnlERbBx79nkoBIUkR1Fkl77FbgwHMoOeHX3ttup+lY+tYj4ariaUVGBP5LxRqAA
	 NVFq4JLcKh6IWd/hdy0YBjYNdg7I5SZWkmC5mApDa5K99J08NDtvHKmpu4dFlVlbxLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JeXhzd58;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340E2606A331
	for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 16:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340E2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JeXhzd58
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56031b4d70eso17579101cf.1
        for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 08:37:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797439070; cv=none;
        d=google.com; s=arc-20260327;
        b=TNXwZ5q9u7hUWYnkP+2dGS94/19Lv6T+kWP2yop5J+yS46j5eQ18G61ZaBzTBPBOPn
         04QR2JKw0by/wFxt/ZftExP+XHEZQeSPtMlFTveDlzSFQTiCIivCcGegf+obkSVs88c+
         Z1bVtTn07somApQasFDOD6bAamMIzakuybXs1oCFQJN/jKG0t8S0r0LO4sQ2I/03Zu+H
         4GIvpTgyVYH9gc5Qi4R7og/bFGY7DSiGlBdLUSyGuWqRY27DjAnLls3+x/tvBu0/gSF/
         SLknSG5FxAsWfH/Gyz6S5XV+oM4p+MFnYQeGrtzDZRsoDAkJ3+KZEF9K8xqJo6onYQQB
         +9GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        fh=6oALSPW3x+9GgAnYO0EeWNwdOmc0tZnFMCbIu87CAuE=;
        b=rgDyM8CysJd6kWNtXnuYSxFkbOI0O9G0ULJJ5sflynsFB8aEHttAE2ek1+KECsSWc0
         a7QlRBlpeQC+un7kT1VSojPaFLIl3YA8P+5VViH0I10SVsDym898HNWwThIDwdHnBC2+
         pjadp5Ao+Q3vxUaJM9jnClMk6wXv+iIk0R3YC6iwB4Ee0m3VD1YfMMqVhNKGciK1kP+U
         LVbqkZDlVAr0B46HcEIfxvMhRsnOfvU+R8etV6yE3RTrpqvww8jy70cfC0K2Z0vvxbFW
         HsiOvejdLi557QzkLl69ogX/YXNdHu16ega/a1z36Xkm8uOVbOGEnlazKvq3x4iQ60O5
         w6qA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439070; x=1798043870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        b=JeXhzd58dMidR4VMZtdPgz3OoHx9+Pd/m2UZLrjxZd/u5PtpHBQLc+Bcji8tlMu7gn
         7OEHZJYPkQ4rlmEDZYdZoruoKjJasM/SQJCsj/HaSZA49Lxo3dGujhvfYjJBwew6HEJk
         1p5hrLrXEmLrOT2uddkaOzpAiDhVy+zSugQVtrYzH+E0iir3j74TWIGHMa8V8mOxMBoS
         6qRQnavJollfB1jNKiX2AE8/dw2BGGeH0r9ivWuM7ubWakiQ513+la/j1Gv95vOCjt6A
         ERMOTGT258e/r1USR9m+WqbOmbEoUpAIiBGPH8qFAxp0rO4DeTvuyEESWoQ8heJDICH/
         Ebnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439070; x=1798043870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        b=QDe4hHJk/S2KvaEVlWkdSnKIf8W3cZC/i5pt9K6K0cbHBrfkMqp/mE9qOGxJhL7NE6
         h4hfWQTUFV7DtFvfbKXJX0ONNRB1RfHrySXNRS/rYrHBr8qxUo0b8LqVd3VrNMuHBG+g
         TqYVbpLZ96E3n9j6XXae7QXYs+r3poFYQ+zEVJkVK1eEVW9k7qof/Ji8oYTEMrcmAlwL
         iWKglWwpS2nDCsoQiSZceYNtUu2WY9TnDAKaXyV4TG2NtMHWwfQs+U0YhM2uAu7rKQBp
         WRjpyibxb2TaJZqFp+qeTfkW9BkeNeEfI2AhZEb9Xf61OKXUdTSsIlD+CuJZvzwCX/4b
         /9NA==
X-Forwarded-Encrypted: i=1; AL+hErHwOulAb9JZPF4VI/kCzXw0vxfyy4wezoCmeWseRuFrw+x6TtRolQkktCBe+Kv0kfOvg6npZnQWtt33Pw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHT7w4hhGzCXIRSai+fFwT3vqZLRFQNh+7azI5MyXa/bzfx1cJ6
	z0HIdrEhYf+hBaQIUzJ8eIOD8Ii+yuWc2yx1TIqMcNpcJQRVRuNAK5GpJjEN9Xoo6abCdi2y9nW
	MEnv8ViIZiQk6TlItk1HTr5vUnOPSjLM=
X-Gm-Gg: AZFdTZe09EEW4oLFV9qPJ6Kpvih8JSmEH3K4sgq4eP2ZbTIahiBJpN3TQjJl/9qIDFH
	7kNfMhmKON9hXF3Gq8T9z+BZSZhQeJxvcGuLlFLo2jVYLYqZfgBmItHkAo3cYh4rcOnGKetSYE6
	Z5awvmkcb9q89ChhlIklpXXcxDQVxBTmu4CKifnj+l74z9JwCcvzvq4qsJCSX8gZHUWmfhUdV7W
	LIt4XjpM0/bX7hp62WdTUQ9B+qBwuaV2BLGnZeqI47Zq/pXI9JPA9PzLW/aGyg38DuxSxMZRH6B
	RQgRYl1NbC492dqI1gEmMjpcm3HYTp5mQ5DKsD8VIT5GXt9m2ppoiSY8e4os+a1XtR2QdQ7yKqp
	Pg0vFT2hMkQNvDF54Vw4nTlG7L//oVwhM/NrhsG+0nvwD+fU0L4If+IGTHBGiJfHd6hHXEGuAQU
	A=
X-Received: by 2002:a05:622a:1790:b0:536:24e4:d8ab with SMTP id
 d75a77b69052e-5603ff78c2cmr43660981cf.55.1797439070058; Wed, 16 Dec 2026
 08:37:50 -0800 (PST)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com> <20261216-aries-audio-v2-14-1bfa21fab238@yahoo.com>
In-Reply-To: <20261216-aries-audio-v2-14-1bfa21fab238@yahoo.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Thu, 17 Dec 2026 01:37:39 +0900
X-Gm-Features: Aa3M54oqCCX9ZDMnN48oGLN68iGc_UrtfykpGodCSevoWBvmFaQgs_0XPxIBUPI
Message-ID: <CAKr_iV5+A9Fc5xWCJpmk+BOLvw5+-MxHDH_68xvZD-CTp2F9+w@mail.gmail.com>
Subject: Re: [PATCH v2 14/14] ASoC: mediatek: Add MT6983 sound card
To: venkat.yadlapati@yahoo.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, bui duc phuc <phucduc.bui@gmail.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Venkat,

On Thu, Dec 17, 2026 at 1:04=E2=80=AFAM Venkat Yadlapati via B4 Relay
<devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:
>
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>
> Add a machine driver for MT6983 (Dimensity 9000) boards with speaker
> amplifiers on the enhanced TDM output, which expect four 32 bit slots at
> 48 kHz, and analog microphones on an MT6338 codec.
>
> The capture links are only added when the board describes the ADDA_IN_BE
> link.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  sound/soc/mediatek/Kconfig               |  11 ++
>  sound/soc/mediatek/mt8192/Makefile       |   1 +
>  sound/soc/mediatek/mt8192/mt6983-sound.c | 227 +++++++++++++++++++++++++=
++++++
>  3 files changed, 239 insertions(+)
>
> diff --git a/sound/soc/mediatek/Kconfig b/sound/soc/mediatek/Kconfig
> index b294f8548737..fb581aff669c 100644
> --- a/sound/soc/mediatek/Kconfig
> +++ b/sound/soc/mediatek/Kconfig

> +config SND_SOC_MT6983_SOUND
> +       tristate "ASoC Audio driver for MT6983 boards with TDM speaker am=
plifiers"
> +       depends on SND_SOC_MT8192 && I2C
> +       select SND_SOC_MT6338
> +       select SND_SOC_TFA9865
> +       help
> +         This adds the ASoC machine driver for MediaTek MT6983 boards
> +         with speaker amplifiers on the enhanced TDM output.
> +         Select Y if you have such device.
> +         If unsure select "N".
> +

Does the MT6983 sound hardware itself really depend on the MT6338 and TFA98=
xx?
These are external, board-specific components, and I don't think the
MT6983 audio hardware block or driver inherently depends on either of them.
I think the patches for each driver should be sent as separate series,
and the MT6983 driver should not select SND_SOC_MT6338 and SND_SOC_TFA9865.

Best regard,
Akari
