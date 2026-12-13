Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150893;
	b=k3i+3EirU9CbB0EHJrekWDvJ4yjS989eUsRn/Iij7G94AuO85wGajHy7c0yDKEhNV8Wl
	 QpwpDJnsIYo+ozt6vU3uFNiigj8KgliYLT+0x+xp0GsP0ELV2qgsdVYqyx2l8w0P1ZZhh
	 +oUtyXd8iMaZBFgySUtzym92yEOyxRfk/NQZzsUsbJsTYRfqiltGNUPTJmW8+UtLxbWnF
	 zPnbt+DVJ3CUVLxsApZ4xde3p6Vi52VvQBxsRyQtUuRrvpb8RLKr5w+l5RgpS/NTNyLLK
	 c43r86fJqdsLrRqnuMzRZK85q+6G92OM0zX27nLHy2FM9v4i2337UVatO4m2L/2xUPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150893;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=K2SbyKmZW7pxdh8o1gEmErZob8jD6FL//WRrUvoN8o4=;
	b=QYwHv62AMJ412uqDZVdDEBxm/Oofjqqrw/PalxtxSiW1lzNc04sJLbIVHjApKQob2yOx
	 xw+K/CMVQmkCOCOJjhLgTKARZJMwDqR0JdxkX1luaz5e0aTEzDpwl6jlWLIGFw3F3MIGp
	 pO3NjERDmyzVnj5r3TJXSYXJsvOLV08pBAlAwikecSkdtz0z1KsTO6ozCvBCQptN+oWQk
	 sKwI3qON1OqViJc/diMyG668VnRG0Aqj8EgAwZRPY7RLBya3yn+qGn0dXVHGCxarcRIPT
	 9cF4ly7BmDiHM03q1OlvsaHOGL1g0gusBeMkz4kDNqNUPP9ljgkV60beeWho3khYqXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfTbT5Iy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3717606B287;
	Sun, 13 Dec 2026 08:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfTbT5Iy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150893;
	b=v+edPMsLq6F4sO106s6IyG8Z3Ku7tgkDmVyEEMATGqSw7MzHF6fJ16JTf2dhoj/FxwiZ
	 Nlb8ol6aO3bQrRgr1OKL5M7CxSAWGSpk9+C3L2Y+NhkObrbZoIRz+xd+2zQ852Gd/vuN/
	 GkemHrFWUt9kHx+JcszfH95gvSQhYYKiuvGQ7FAi3YMO7/E4uUFP+M9psVpcUMs3Xwoox
	 GUNq0b9D9ZArt2frucQbpU1ikT85duWnRIwNJLmKV415i5uD916IslHcl/aFedMDNQgwe
	 kffpdDzBjjBOvFm31xNgc9EaFzm/ln0kdmuIpmCeJqs9JeXxYtK8ys/V6fKu825mDQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150893;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=K2SbyKmZW7pxdh8o1gEmErZob8jD6FL//WRrUvoN8o4=;
	b=nWl03qPv10Cka2mXGgrwMIkgtH/ULKGsZQeGIMKNAra0wXNF1oGZMkpbWfjcUw7fYjr5
	 2Yc7NPL6evWqQ+iwqR+Z3zPyAUgbNC89CmX3kQXc9neJJy9mktAVF085QR/09kYlAOuPg
	 20oK7rLca9D31XPoHBAV3d594bzdRFk1VHrCtrBS17y1fti28wJXJSfGUUX3swT9z0HPv
	 vzWiD/NVlKZxjPrXCSCOzfJMlDDA/ULgi6e2XTdtCpcn3UgBwtgKEQoLQHLni1JO8zoTy
	 BZAwmvh1DV2nDKGZET2mpXhWUBbmJGn68mpXxKlnxd8+w9bMwdwrWtvAjUFLzvDbIsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D42761F01805;
	Sun, 13 Dec 2026 08:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150893;
	bh=K2SbyKmZW7pxdh8o1gEmErZob8jD6FL//WRrUvoN8o4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=mfTbT5IyA7em6bh3G5yThiU9szrVwJokEMS4gX1GQIZdGocgeVm7Mk8dklCONbvj1
	 Q+44G/b+sW5mtsb5O6/skmz3j/0KBVN1uKDxXGltylo9+vZ1AMtImR9/R4g8+PhsfP
	 yCvBDimai2MM+1xEocidQaORExDDohTk2zP/v0NjVApGB10tSBvzucKvsiaJslafxQ
	 6oVxGfUlnWcUIaiJy31BSbUu6WaV2Y8uFUtFy2t7aNfqGI9vXZuhYStWfqhZz1utc0
	 q5PQ0iR1arpeH0n7BsAw/jGjyHjrVl4YHiKCPpsy+3BHbiMfI4fKxu9uiLB5sOUWly
	 FHFeCxwpgzcjA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6130D5336B;
	Sun, 13 Dec 2026 08:34:46 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 00/11] ASoC: mediatek: Add MT6983 audio
Date: Sun, 13 Dec 2026 14:04:44 +0530
Message-Id: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3USQct3E0pTMfN0UYwPzNAOzRHMTY1MloI6CotS0zAqwadGxEH5
 xaVJWanIJyAil2loAqPtxcW8AAAA=
X-Change-ID: 20261213-aries-audio-d307f06a7435
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150884; l=2766;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=+hJ48fBsMkRt4jmP6QJbG3/3Z495N6kCRpN3mTpNEns=;
 b=jcALjJQbr56RxER61fLMi0LuXyGvZeQX1DNwxzAN2AHru3Bk+OA3YZn+ATPRwL+WpFjZ2EJaD
 kMszNxdpIH/D/2EiIg6sNjNA+PbA/dUb9OUVZAwLW7eizR//8ZTHZ6Q
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

Audio for the MediaTek MT6983 (Dimensity 9000), on the OnePlus Pad: four
TFA9874 speaker amplifiers on the enhanced TDM output, and the analog
microphone through the MT6338 codec over MTKAIF.

The MT6983 AFE is close to the MT8192 one and is added to that driver,
after making its SoC differences data.

The MT6338 needs the 26 MHz audio clock from the MT6685 PMIC clock
buffer. That driver depends on the MediaTek SPMI PMIC MFD, which isn't
merged yet, and will follow once it is.

Tested on the OnePlus Pad with PipeWire: speaker playback.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (11):
      dt-bindings: sound: mt8192-afe-pcm: Add MT6983
      dt-bindings: sound: Add MediaTek MT6338
      dt-bindings: sound: Add NXP TFA9873 and TFA9874
      dt-bindings: sound: Add MediaTek MT6983 sound card
      ASoC: mediatek: mt8192: Add SoC specific data
      ASoC: mediatek: mt8192: Allow a private regmap
      ASoC: mediatek: mt8192: Add the enhanced TDM output
      ASoC: mediatek: mt8192: Add MT6983
      ASoC: codecs: Add MediaTek MT6338
      ASoC: codecs: Add NXP TFA9873 and TFA9874
      ASoC: mediatek: Add MT6983 sound card

 .../devicetree/bindings/sound/mediatek,mt6338.yaml |  54 +++
 .../bindings/sound/mediatek,mt6983-sound.yaml      | 108 +++++
 .../devicetree/bindings/sound/mt8192-afe-pcm.yaml  | 378 ++++++++++++------
 .../devicetree/bindings/sound/nxp,tfa9873.yaml     |  67 ++++
 MAINTAINERS                                        |  14 +
 sound/soc/codecs/Kconfig                           |  21 +
 sound/soc/codecs/Makefile                          |   4 +
 sound/soc/codecs/mt6338.c                          | 247 ++++++++++++
 sound/soc/codecs/tfa9873.c                         | 440 +++++++++++++++++++++
 sound/soc/mediatek/Kconfig                         |  11 +
 sound/soc/mediatek/mt8192/Makefile                 |   4 +-
 sound/soc/mediatek/mt8192/mt6983-sound.c           | 199 ++++++++++
 sound/soc/mediatek/mt8192/mt8192-afe-clk.c         |   3 +
 sound/soc/mediatek/mt8192/mt8192-afe-common.h      |  23 ++
 sound/soc/mediatek/mt8192/mt8192-afe-pcm.c         | 134 ++++++-
 sound/soc/mediatek/mt8192/mt8192-dai-adda.c        |  34 ++
 sound/soc/mediatek/mt8192/mt8192-dai-etdm.c        | 281 +++++++++++++
 sound/soc/mediatek/mt8192/mt8192-reg.h             |  52 +++
 18 files changed, 1941 insertions(+), 133 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-audio-d307f06a7435

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


