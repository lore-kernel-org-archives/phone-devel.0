Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436968;
	b=LRDl/EWjnnmxs4NyM5jH3GK8OBHfpxmKN66AIwelefZq+0jzX0I3YDWH0r1Z7p6BHDhJ
	 GKtc+EiLskN7x3aFQIzZOOAee+6uM9uxREiCsquRXHYfCIagyF498aVTb0cOY0TeYhWHi
	 RzzFw5Tbg20jc8pJbYZV4lX4oQEBq9LtNqceMrmUCaeuNi7sfovAEBfK3jUOxSuJm6rI7
	 ndE64L848RXVBeoNU1v3RKis0q1XtB2Sf5lpiETTn3FA2I25dZww78nxvpLnuFwgBo+L0
	 IiNFqG1M74UeolHGM6VEJ6krqUwNNobr2uZ+814aVfQwJwlkjOtbjw+7e1Yhmshsxlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436968;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3mnNe4M8QFXdrYY29trN7bnYx2xC/pgjFaladr0ZhcQ=;
	b=JlATYqX0kT+NOTLLL31xvrcPBc1ghmTmCfZcw26yVwHPwDF6LdnlgEXa5VOFxuUGPTt5
	 1a+LXYFqzAkr9US2Hhq6bzWYzXUs8cLd9oGeh772FD1ggNHD6PsBta6ZzXihPn52ebO5K
	 +iDeC2xpQrH8dJnMBJRA+l5y4TNf8qWMH2il8uq5jDN8Osh8ddKRHaio0J4QOBkj0gxfR
	 RTH2GLN1TTpfQgyJxoI7JKN+KH/6DuOxdzfVl2/D6yrMwTDB9EBaEEjVWk+Xivp3a2nAg
	 j94vzTyi4puReTqN1TpVphhs3TLD3JOEhnbKk9tH8P9ZtX9eRXpChWaFI08uFsxSp5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltbC0DHN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA61606A321;
	Wed, 16 Dec 2026 16:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltbC0DHN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797436968;
	b=xm5pLtQwyJLX8q1tFeMwgDnj9VBTdM18cllNcACiDyzXJEJ9ezShp6WNwNACeUyJS2Fh
	 JpPPBqnVLBO7yaNCzMacTjFzXNQvtxul10o12Yp4YCNsRKxDkxXCT+E0nzGxI6jo4Xofz
	 Tr5L7PLTJONowSG63VlPW54e73e5gcBy5oytpQ6hYYXvVgYCeXkVFRUEI/yVRgUFurvqc
	 ILcu1R+iCTO8u6FbH1ygzz4YVUuNO03zAFk3BO+dXEsnBz4qMQCa8GeAysrOtotxBbThY
	 7xxNIpI2m2vqadPKx5xHCidcmp5aNAN587fdPzCyRBZlfaXNrQQNVqbij2S/F/nzGOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436968;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3mnNe4M8QFXdrYY29trN7bnYx2xC/pgjFaladr0ZhcQ=;
	b=wjOXLOGND5DvT3jrUc6h0Ov6XtZvjnmvGfBOZ5K91T1/i2TrUggUjBX6uBwT2WF0VmNB
	 oVJvdc2PvicciGRkiBc4zWPrCurCTHiVsmqc1J1OVd/VZoBLHkShT2xacSXw0tzHRVEkj
	 r/sG0lpUoh9ofq5X7KvxQ4uFEYFYSkGZ6ycdIHXGDqfzEOXquCT2WVGfvq7sLsrMalcO/
	 vCI4mhSUjiqgjvIMGzAgLb+UIJei0o7y/fsoe4UWzZS/8aBVAj/+LZZR916ONudS3yM8+
	 zmnFD/E5SGEnOiRz5bsufVW+EhBBdM4KJjeLiC0TLlYJaQU7fbIxk3bN2akgtZQtQWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0BD741F01573;
	Wed, 16 Dec 2026 16:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436968;
	bh=3mnNe4M8QFXdrYY29trN7bnYx2xC/pgjFaladr0ZhcQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ltbC0DHNTBVD5w/z8pQTxiGf2kIZtC6iPCxMyZ9GZ0kB/fbQv2KRjKHcCLTzE9/Sh
	 rBKndkfUvhCcSJIpnaO48sBI/TGDhN1KI/yzlJ3G2Rr61mtZR9P8bLT+pSGmseC3Wr
	 CpmRPr9nyihSkRk7AOLhuS3Xt7Yd1q1pD+SUTX70MwJQ495htWefB1cKsGKiLO9d05
	 O548o92s/8AUtopcTgz6sWhdve+vD7D0rtNgM3jdi8HixHo4vvgqcdnn/u5X/8qx4f
	 3cwqNDrE6xnCfH9hZ2/3VhzSPMsFoE+RqJC01hC6RHAaqDeRf9TXm3BTWsya0Wf3PN
	 SJPnhQrQ1xe3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8EAC3547F4;
	Wed, 16 Dec 2026 16:02:46 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Wed, 16 Dec 2026 21:32:54 +0530
Subject: [PATCH v2 14/14] ASoC: mediatek: Add MT6983 sound card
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
Message-Id: <20261216-aries-audio-v2-14-1bfa21fab238@yahoo.com>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
In-Reply-To: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436961; l=8787;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=8o6xVa3EGnEirADU8EhrFJVQPTZOt8N3ktkJMHpqi0k=;
 b=sQzYElbh2PqpLXt1CoinQ4vxW4M2u5CvPIfiUSlp0mN46jW4E6CF8jSg2Okb4hCWKMGN1VoQn
 9YtLaUaWXOQCrFcZPqo/5uoRzvVQxuD+1qhCdmr12uR6/AIFiFy/mw/
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add a machine driver for MT6983 (Dimensity 9000) boards with speaker
amplifiers on the enhanced TDM output, which expect four 32 bit slots at
48 kHz, and analog microphones on an MT6338 codec.

The capture links are only added when the board describes the ADDA_IN_BE
link.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 sound/soc/mediatek/Kconfig               |  11 ++
 sound/soc/mediatek/mt8192/Makefile       |   1 +
 sound/soc/mediatek/mt8192/mt6983-sound.c | 227 +++++++++++++++++++++++++++++++
 3 files changed, 239 insertions(+)

diff --git a/sound/soc/mediatek/Kconfig b/sound/soc/mediatek/Kconfig
index b294f8548737..fb581aff669c 100644
--- a/sound/soc/mediatek/Kconfig
+++ b/sound/soc/mediatek/Kconfig
@@ -322,6 +322,17 @@ config SND_SOC_MT8192
 	  Select Y if you have such device.
 	  If unsure select "N".
 
+config SND_SOC_MT6983_SOUND
+	tristate "ASoC Audio driver for MT6983 boards with TDM speaker amplifiers"
+	depends on SND_SOC_MT8192 && I2C
+	select SND_SOC_MT6338
+	select SND_SOC_TFA9865
+	help
+	  This adds the ASoC machine driver for MediaTek MT6983 boards
+	  with speaker amplifiers on the enhanced TDM output.
+	  Select Y if you have such device.
+	  If unsure select "N".
+
 config SND_SOC_MT8192_MT6359_RT1015_RT5682
 	tristate "ASoC Audio driver for MT8192 with MT6359 RT1015 RT5682 codec"
 	depends on I2C && GPIOLIB
diff --git a/sound/soc/mediatek/mt8192/Makefile b/sound/soc/mediatek/mt8192/Makefile
index 242fd7e5b580..98bb887433e4 100644
--- a/sound/soc/mediatek/mt8192/Makefile
+++ b/sound/soc/mediatek/mt8192/Makefile
@@ -15,3 +15,4 @@ snd-soc-mt8192-afe-y := \
 obj-$(CONFIG_SND_SOC_MT8192) += snd-soc-mt8192-afe.o
 obj-$(CONFIG_SND_SOC_MT8192_MT6359_RT1015_RT5682) += \
 	mt8192-mt6359-rt1015-rt5682.o
+obj-$(CONFIG_SND_SOC_MT6983_SOUND) += mt6983-sound.o
diff --git a/sound/soc/mediatek/mt8192/mt6983-sound.c b/sound/soc/mediatek/mt8192/mt6983-sound.c
new file mode 100644
index 000000000000..5126693c9f14
--- /dev/null
+++ b/sound/soc/mediatek/mt8192/mt6983-sound.c
@@ -0,0 +1,227 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * MediaTek MT6983 ALSA SoC machine driver for ETDM speaker amplifiers
+ * and MTKAIF microphone capture.
+ */
+
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/sizes.h>
+#include <sound/pcm_params.h>
+#include <sound/soc.h>
+
+#include "../common/mtk-soc-card.h"
+#include "../common/mtk-soundcard-driver.h"
+
+static int mt6983_etdm_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
+				       struct snd_pcm_hw_params *params)
+{
+	/* the amplifiers expect four 32 bit slots at 48 kHz */
+	hw_param_interval(params, SNDRV_PCM_HW_PARAM_RATE)->min = 48000;
+	hw_param_interval(params, SNDRV_PCM_HW_PARAM_RATE)->max = 48000;
+	hw_param_interval(params, SNDRV_PCM_HW_PARAM_CHANNELS)->min = 4;
+	hw_param_interval(params, SNDRV_PCM_HW_PARAM_CHANNELS)->max = 4;
+	snd_mask_reset_range(hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT),
+			     0, (__force unsigned int)SNDRV_PCM_FORMAT_LAST);
+	params_set_format(params, SNDRV_PCM_FORMAT_S32_LE);
+
+	return 0;
+}
+
+/*
+ * The playback memory interfaces feed ETDM_OUT_BE without a sample rate
+ * converter, so the front ends have to run at the 48 kHz of the back end.
+ */
+static int mt6983_playback_startup(struct snd_pcm_substream *substream)
+{
+	int ret;
+
+	ret = snd_pcm_hw_constraint_single(substream->runtime, SNDRV_PCM_HW_PARAM_RATE, 48000);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+static const struct snd_soc_ops mt6983_playback_ops = {
+	.startup = mt6983_playback_startup,
+};
+
+static int mt6983_capture_startup(struct snd_pcm_substream *substream)
+{
+	int ret;
+
+	ret = snd_pcm_hw_constraint_single(substream->runtime, SNDRV_PCM_HW_PARAM_RATE, 48000);
+	if (ret < 0)
+		return ret;
+
+	ret = snd_pcm_hw_constraint_single(substream->runtime, SNDRV_PCM_HW_PARAM_CHANNELS, 1);
+	if (ret < 0)
+		return ret;
+
+	/* the VUL12 buffer is in audio SRAM */
+	ret = snd_pcm_hw_constraint_minmax(substream->runtime, SNDRV_PCM_HW_PARAM_BUFFER_BYTES,
+					   0, SZ_32K);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+static const struct snd_soc_ops mt6983_capture_ops = {
+	.startup = mt6983_capture_startup,
+};
+
+/* FE */
+SND_SOC_DAILINK_DEFS(playback1,
+		     DAILINK_COMP_ARRAY(COMP_CPU("DL1")),
+		     DAILINK_COMP_ARRAY(COMP_DUMMY()),
+		     DAILINK_COMP_ARRAY(COMP_EMPTY()));
+
+SND_SOC_DAILINK_DEFS(playback12,
+		     DAILINK_COMP_ARRAY(COMP_CPU("DL12")),
+		     DAILINK_COMP_ARRAY(COMP_DUMMY()),
+		     DAILINK_COMP_ARRAY(COMP_EMPTY()));
+
+SND_SOC_DAILINK_DEFS(capture1,
+		     DAILINK_COMP_ARRAY(COMP_CPU("UL1")),
+		     DAILINK_COMP_ARRAY(COMP_DUMMY()),
+		     DAILINK_COMP_ARRAY(COMP_EMPTY()));
+
+/* BE */
+SND_SOC_DAILINK_DEFS(etdm_out,
+		     DAILINK_COMP_ARRAY(COMP_CPU("ETDMOUT")),
+		     DAILINK_COMP_ARRAY(COMP_DUMMY()),
+		     DAILINK_COMP_ARRAY(COMP_EMPTY()));
+
+SND_SOC_DAILINK_DEFS(adda_in,
+		     DAILINK_COMP_ARRAY(COMP_CPU("ADDA")),
+		     DAILINK_COMP_ARRAY(COMP_DUMMY()),
+		     DAILINK_COMP_ARRAY(COMP_EMPTY()));
+
+enum {
+	MT6983_PLAYBACK1,
+	MT6983_PLAYBACK12,
+	MT6983_ETDM_OUT,
+	MT6983_CAPTURE1,
+	MT6983_ADDA_IN,
+};
+
+static struct snd_soc_dai_link mt6983_dai_links[] = {
+	[MT6983_PLAYBACK1] = {
+		.name = "Playback_1",
+		.stream_name = "Playback_1",
+		.trigger = {SND_SOC_DPCM_TRIGGER_PRE,
+			    SND_SOC_DPCM_TRIGGER_PRE},
+		.dynamic = 1,
+		.playback_only = 1,
+		.ops = &mt6983_playback_ops,
+		SND_SOC_DAILINK_REG(playback1),
+	},
+	[MT6983_PLAYBACK12] = {
+		.name = "Playback_12",
+		.stream_name = "Playback_12",
+		.trigger = {SND_SOC_DPCM_TRIGGER_PRE,
+			    SND_SOC_DPCM_TRIGGER_PRE},
+		.dynamic = 1,
+		.playback_only = 1,
+		.ops = &mt6983_playback_ops,
+		SND_SOC_DAILINK_REG(playback12),
+	},
+	[MT6983_ETDM_OUT] = {
+		.name = "ETDM_OUT_BE",
+		.no_pcm = 1,
+		.playback_only = 1,
+		/* default when the board only sets dai-format */
+		.dai_fmt = SND_SOC_DAIFMT_DSP_A | SND_SOC_DAIFMT_NB_NF |
+			   SND_SOC_DAIFMT_CBC_CFC,
+		.be_hw_params_fixup = mt6983_etdm_hw_params_fixup,
+		SND_SOC_DAILINK_REG(etdm_out),
+	},
+	[MT6983_CAPTURE1] = {
+		.name = "Capture_1",
+		.stream_name = "Capture_1",
+		.trigger = {SND_SOC_DPCM_TRIGGER_PRE, SND_SOC_DPCM_TRIGGER_PRE},
+		.dynamic = 1,
+		.capture_only = 1,
+		.ops = &mt6983_capture_ops,
+		SND_SOC_DAILINK_REG(capture1),
+	},
+	[MT6983_ADDA_IN] = {
+		.name = "ADDA_IN_BE",
+		.no_pcm = 1,
+		.capture_only = 1,
+		SND_SOC_DAILINK_REG(adda_in),
+	},
+};
+
+static const struct snd_soc_dapm_widget mt6983_widgets[] = {
+	SND_SOC_DAPM_SPK("Speakers", NULL),
+	SND_SOC_DAPM_MIC("Internal Mic", NULL),
+};
+
+static const struct snd_kcontrol_new mt6983_controls[] = {
+	SOC_DAPM_PIN_SWITCH("Speakers"),
+	SOC_DAPM_PIN_SWITCH("Internal Mic"),
+};
+
+static struct snd_soc_card mt6983_card = {
+	.driver_name = "mt6983",
+	.owner = THIS_MODULE,
+	.dai_link = mt6983_dai_links,
+	.num_links = ARRAY_SIZE(mt6983_dai_links),
+	.dapm_widgets = mt6983_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(mt6983_widgets),
+	.controls = mt6983_controls,
+	.num_controls = ARRAY_SIZE(mt6983_controls),
+};
+
+static struct mtk_platform_card_data mt6983_card_data = {
+	.card = &mt6983_card,
+};
+
+static const struct mtk_soundcard_pdata mt6983_pdata = {
+	.card_name = "mt6983-sound",
+	.card_data = &mt6983_card_data,
+};
+
+static const struct of_device_id mt6983_sound_dt_match[] = {
+	{ .compatible = "mediatek,mt6983-sound", .data = &mt6983_pdata },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, mt6983_sound_dt_match);
+
+static bool mt6983_has_link(struct device_node *np, const char *name)
+{
+	const char *link;
+
+	for_each_available_child_of_node_scoped(np, child)
+		if (!of_property_read_string(child, "link-name", &link) &&
+		    !strcmp(link, name))
+			return true;
+
+	return false;
+}
+
+static int mt6983_sound_probe(struct platform_device *pdev)
+{
+	bool capture = mt6983_has_link(pdev->dev.of_node, "ADDA_IN_BE");
+
+	mt6983_card.num_links = capture ? ARRAY_SIZE(mt6983_dai_links) : MT6983_CAPTURE1;
+	mt6983_card.num_controls = capture ? ARRAY_SIZE(mt6983_controls) : 1;
+	return mtk_soundcard_common_probe(pdev);
+}
+
+static struct platform_driver mt6983_sound_driver = {
+	.driver = {
+		.name = "mt6983-sound",
+		.of_match_table = mt6983_sound_dt_match,
+		.pm = &snd_soc_pm_ops,
+	},
+	.probe = mt6983_sound_probe,
+};
+module_platform_driver(mt6983_sound_driver);
+
+MODULE_DESCRIPTION("MediaTek MT6983 ALSA SoC machine driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


