Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436965;
	b=NZ1GhuUcT6gH9+RFjKDDc+k3IofFue86++2BYBSmipgPmsxEquAkIeasS4jsVVltkinw
	 SJeLt5uDvav3OhpokxT9Ltt2MurT0FcsryitA/brhpiUuUukgpca6BqMvgeasbtr+kT5i
	 kDDTPYahev7a+mbzlEmbAEUsA4vohxN3PHrs1DA3bTU0TouhPpG5wo4g3kALAamiGR+Gl
	 /B5ujZc1iC4n62yIv5S30hAbRAkr8GEnEQLvbSwSkq4YlVeZuM/YFoVv2yVgGVJpCC4tV
	 KRRYxdFAMmkX5w02t+tpHoyN26mEMr6/4n92O5yEyQHsaX6u1T9HSie+jhiRJFI/oUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436965;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=G9B+QO786f43YGU8P2c5QyNUBS9xruxpifV/GkHR+3E=;
	b=Ewv/3DCGP2ZBF6ojIkvVKFXbz/S5Nd1Z1FllXy/0TTwF7lOzXmAO72E9alB2J6WHY7fn
	 c37uGCWnNwoNTe4G5NkJcM1BLmnrshxRPRQJQvqnMNdbOqMdB33J3JpIhL2940Kc1Gqrd
	 21CWU5SeY7+brIO3j/pXrjfOfroFXasaZXdONkWnenuRwRcRi/0rpkDi+TB0qVgTVGYtP
	 hk+fMpQcS94ZouyTqz3RyLqBDo3Q9P+mUkmh+n6GmftNEkMCnYo5qEm9t6C3I9ld6/z6s
	 uuxVe81JbeSWXU5N0sLTXrYtxhhi04ZMCWwCQblIo/BbZds+6S9i80GdWyLcwBf7S8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UCYTMunm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DD1606A31D;
	Wed, 16 Dec 2026 16:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UCYTMunm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797436964;
	b=wc90JYWQm92tg+iEqvGZBjcWQECBL/SNFKHlAzgj9RuMuQjyF2TvRNbqmrUqm54koGif
	 i38wBSt/eITXURe6GoXQ3Vey7xY30TOpZnEs31sBR4uYFfrWTogIO7ze2ccNDkD+9u4Wq
	 e+o0ERVTZlPHtbaa0Q/lVwNyBE2BfHTcd25uwM6Edf4ZlbY6B7jXgr5utLgAZ9uKM0ngL
	 lHsNRj/M2OntJVr43p9uPN5lwcD3Sb6RmKOy5s2dTODMVR7aQC/8harqnd+dCeLy1qYex
	 LU5OuFFPmVScyw2VQElSiule1S29h0cwONa8/OyIKAPrlaeQzng5Z6kAhF9jPStcfcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436964;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=G9B+QO786f43YGU8P2c5QyNUBS9xruxpifV/GkHR+3E=;
	b=b8b61sUHj53AoWFN1DF5swly+EaIaarYz7YhBlKvfaLFxtvGr1QVUzl9PvcsTsEJdyzz
	 weWIGGzoT5ig2VuaU2woZaV1H8LKsffprfwICYaWmBbN/PMu60oGtD84WXrtpUiqajqyx
	 Ew66VUcuXiXlbWBr5yi99mbXfTGc9UU3LutQaRr4h8ZTyeTg9s6TUlg1D0DmDui/v9cYr
	 spn3Gp45UP4judx6FvOjlMEDg/Gb7V6XMkKaBFE8MNthX5DP4Zto6iUeAS8IEAnXXF7dw
	 lmVDbPssnAbiSJE/UR1Vvp38+TV8VCF7blURErDWS6U8Wi/8XlvUh/0Dh59SCbljkmQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D7DD91F01562;
	Wed, 16 Dec 2026 16:02:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436964;
	bh=G9B+QO786f43YGU8P2c5QyNUBS9xruxpifV/GkHR+3E=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UCYTMunmuoPS7BfOXViUtZsZSLxPmLN0PIaWZytoryxIUbnr0RKC3VrEMvzgTRlo/
	 pdX7lb6RDP6lUSnRR+qlj0TaVdSp1a5v6KO21hEMduYCvvgfMubUNpSBUyjYea1Dkv
	 yv8pBwGjAW2Ryz0TW0FWXrcsdrUUaw68eoNnj/hmL6fOrq2Ml/zDzH7/O5I5umJvER
	 3APs9ZZbp9dquLoAwTtdcGCuah2ssodA1fiK49S37UrDGewseHwLuBMzDktb3EZzqr
	 JhzNtKj9P9zsYMg2ODMrOIEQxVExJzofjNfR2BmDGelW3FIJRnRtKPt2A+2QnjNFBp
	 0kEnx1kKuTspA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 38E1A547C5;
	Wed, 16 Dec 2026 16:02:43 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH v2 00/14] ASoC: mediatek: Add MT6983 audio
Date: Wed, 16 Dec 2026 21:32:40 +0530
Message-Id: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ7CIBQFr9L8tRiglqIr72G6QKDyTSwGWmLTc
 Hehbl1OMm/eBtEGtBEuzQbBJozopwL80IB2anpYgqYwcMoF46wlqupELQY9MS3tRypUf2o7KIt
 3sCN+9tpt+HFc7k+r55qohsM4+7Dud4lV7385MUKJkIJ30pwNNfK6Kuf9UfsXDDnnL4vRKK24A
 AAA
X-Change-ID: 20261213-aries-audio-d307f06a7435
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, Stephan Gerhold <stephan@gerhold.net>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436961; l=5606;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=tkJV1NqkB/eOcfiJBiiVDvyJV/MPw/rZNeS4DzT3F2Q=;
 b=29TW9MeYidgyxd/+6RD+RcK2Rc/VByCI4r4D9QwkVuznWzCdjIILT1TFeoX1sotB2xPrV1xfE
 mTX4mLVdFCIBbxcEhMsIzqk+4OU5efTK6TyzeViXNZ4LEuD6e6ivoPV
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
after making its SoC differences data. The TFA9873 and TFA9874 are added
to the TFA9865 driver: they have its control registers and no DSP, so
they don't fit the DSP bypass of the TFA2 driver RFC [1]. Their board
settings come from the NXP container file of the device.

The first two patches are MT8192 fixes that can be applied on their
own: the ADDA events fail since v7.4-rc1 on boards that set the audio
pins up with their default pinctrl state, like the MT6983 one, and a
stream open across system suspend doesn't resume.

The MT6338 needs the 26 MHz audio clock from the MT6685 PMIC clock
buffer. That driver depends on the MediaTek SPMI PMIC MFD, which isn't
merged yet, and will follow once it is.

Tested on the OnePlus Pad with PipeWire, on next-20261211 with these
patches: speaker playback on each amplifier, microphone capture (speaker
to microphone loopback), and suspend and resume during playback.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

[1] https://lore.kernel.org/all/20260802-tfa98xx-upstream-v1-0-4dd55cdd658a@ixit.cz/

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Changes in v2:
- Rebased on broonie/sound for-next: v1 didn't apply (MAINTAINERS
  context from linux-next) (Mark)
- Binding subjects use "ASoC: dt-bindings:" (Mark, Krzysztof)
- MT6983 AFE in its own schema, mediatek,mt6983-audio.yaml, instead of
  in the MT8192 one: its clock list is the MT8192 list without the two
  infracfg clocks in the middle, so it can't be the same list with new
  clocks at the end (Krzysztof); the example no longer includes headers
  from other trees. All bindings pass dt_binding_check (Krzysztof).
- TFA9873/TFA9874 added to the TFA9865 driver and binding instead of a
  new driver: same register interface; the container parser now checks
  every offset and field against the file. Cc David and Stephan for the
  TFA2 RFC and the TFA989x driver.
- New patch: skip the MT8192 audio pin states a board doesn't define
  (the ADDA events failed with -EIO since v7.4-rc1, breaking capture)
- New patch: restore the MT8192 AFE registers and buffer addresses after
  system sleep (a stream open across suspend didn't resume)
- Sound card: the speaker link no longer ignores suspend, so the
  amplifiers are powered down during system sleep
- Review fixes from the automated review of v1: no unclocked AFE
  register reads after resume, AUDIO_TOP_CON updated through the audsys
  syscon regmap, match data checked, ETDM format from set_fmt() and no
  64 kHz, VUL12 capture in audio SRAM only, SRAM buffer cleared before
  use, card requires audio-routing, MT6338 MICBIAS voltage from DT
- Dropped linux/mod_devicetable.h and the code comments referring to
  the vendor driver; the file headers keep their attribution
- Link to v1: https://patch.msgid.link/20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com

---
Venkat Yadlapati (14):
      ASoC: mediatek: mt8192: Skip audio pin states a board doesn't define
      ASoC: mediatek: mt8192: Restore the AFE registers after system sleep
      ASoC: dt-bindings: Add MediaTek MT6983 AFE
      ASoC: dt-bindings: Add MediaTek MT6338
      ASoC: dt-bindings: nxp,tfa9865: Add TFA9873 and TFA9874
      ASoC: dt-bindings: Add MediaTek MT6983 sound card
      ASoC: mediatek: mt8192: Add SoC specific data
      ASoC: mediatek: mt8192: Allow a private regmap
      ASoC: mediatek: mt8192: Add the enhanced TDM output
      ASoC: mediatek: mt8192: Add MT6983
      ASoC: codecs: Add MediaTek MT6338
      ASoC: codecs: tfa9865: Get the chip data from the match table
      ASoC: codecs: tfa9865: Add TFA9873 and TFA9874
      ASoC: mediatek: Add MT6983 sound card

 .../devicetree/bindings/sound/mediatek,mt6338.yaml |  61 +++
 .../bindings/sound/mediatek,mt6983-audio.yaml      | 287 +++++++++++
 .../bindings/sound/mediatek,mt6983-sound.yaml      | 109 +++++
 .../devicetree/bindings/sound/nxp,tfa9865.yaml     |  29 +-
 MAINTAINERS                                        |   7 +
 sound/soc/codecs/Kconfig                           |  24 +-
 sound/soc/codecs/Makefile                          |   2 +
 sound/soc/codecs/mt6338.c                          | 284 +++++++++++
 sound/soc/codecs/tfa9865.c                         | 531 +++++++++++++++++++--
 sound/soc/mediatek/Kconfig                         |  11 +
 sound/soc/mediatek/mt8192/Makefile                 |   4 +-
 sound/soc/mediatek/mt8192/mt6983-sound.c           | 227 +++++++++
 sound/soc/mediatek/mt8192/mt8192-afe-clk.c         |   3 +
 sound/soc/mediatek/mt8192/mt8192-afe-common.h      |  26 +
 sound/soc/mediatek/mt8192/mt8192-afe-gpio.c        |  10 +-
 sound/soc/mediatek/mt8192/mt8192-afe-pcm.c         | 208 +++++++-
 sound/soc/mediatek/mt8192/mt8192-dai-adda.c        |  65 ++-
 sound/soc/mediatek/mt8192/mt8192-dai-etdm.c        | 324 +++++++++++++
 sound/soc/mediatek/mt8192/mt8192-dai-tdm.c         |   2 +-
 sound/soc/mediatek/mt8192/mt8192-reg.h             |  52 ++
 20 files changed, 2200 insertions(+), 66 deletions(-)
---
base-commit: 8612adb574a470c02553310f8f5dd399010bfc83
change-id: 20261213-aries-audio-d307f06a7435

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


