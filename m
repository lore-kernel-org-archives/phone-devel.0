Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150901;
	b=LC/AhoelV+jQcUsEtgEQbbekseHlyVCTGR/faYSzAmcoLQJhsDryumoz4botTLmIVmya
	 Q3jdUtNhJlGWn+xRCy97vmoURkvSnyTHgfJQsh+39FDxtcwvT5iB/JtI8Oi73tCJ9snfC
	 CtCcyG3cAVBTpW53/W72McsCCrXxPrvGkwus+Ks4xe8EO/3qBNy9oMSmCnINocXz9exPf
	 oBrd/Ed83Ly3j8ghAL78Guy8Bri7PfZxPw9Ataj+oz3ggBi4oGqyS18owL+80ak108cAf
	 +Rc09hl/wS6JuZD8T2sPIwlCiGJdsE1LWPT8juxcxkVAEfVSFNl/0QqLpnJh+ilpLUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150901;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XIerNJSzUK4dgyAyopvmdtEhfoZdhQP54BtefgtzVxk=;
	b=19NuHzGOGqyWMlY97xpHg1zAvkaR5aGB2TI9YbwJdBlvCF+nt6BBMUa8I6X1yTjOHlDJ
	 1oKEm7HOYglnNqYzwKd8LFDHLrDIY6u0An8cog4HZlLisYjqUsc53cpS3+p4oLFeTWmz0
	 onnYBXrcRZwqSM4S844Um8s4eF3lP0vXqCFuBSe6TZxGhKpN5F1Sz+kMDcj6cTwvjTiQ3
	 7bfsC1+uFq6IsFp6NJKqhmcbCBIafMM9Plw3cD0HXlxvsVQOys7F3A1UDRt8FUFM/aloK
	 V1v52PCfeEhZk9WYqAmXl/In/ri0gXHZa4twI8TsOKe1ZvO3OV/kMzFnd9KKeKn2evg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oP8F6apz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAEA607B557;
	Sun, 13 Dec 2026 08:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oP8F6apz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150901;
	b=XvEvHfhPMBew/XYLNaj0bBEW6NvkU8HKr9QUOgB4jI8QXIbB7EOG2NnFbzJJh3ydLZKi
	 4pBkcP4m0tZOlaWs4jnMGOnrTOw7l0jfzD3ByjhqRwWt+64M0Y+Mr+EcioNsFTiHVSFe4
	 8ynKSRIQe0AZDsim2ccxnxuHCs+wj+v10FUCJbJGq5NzIES23vJnYS/MkMwcnztw2mV72
	 ZMSJ07xP24vrFotOpVq8dwBUZ6K+bXAf4Pi9XavH+cCO/dtaOSYb3Tvee9gY3tPc/fSdk
	 lRFsv2lcTUdgKyOJ+0bazc3hY4hiIOyhZs+FHanZZ2h3BgLH1tOxfZFCxJUgwHLEOuw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150901;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XIerNJSzUK4dgyAyopvmdtEhfoZdhQP54BtefgtzVxk=;
	b=NLpsVEWZuSDGxoanLboFW58eiB4lbZG7Sz5KElop2jPmbS2G3JinaKsTFjaG83zPP2vC
	 grMVgIE4VzN8/Ssle1UY9F2u9UKMYMrg/C9Q2GfvOQoOr3jesiw6uj1asn1luoxmwWXO1
	 wk0mFmqVB9SivaOFkK508PM5sRjfjhGli+wgWdCESBozUHiOcKhKBiViYrHcwZtDQ6lqV
	 iNj0pHHg/TZwPXPSEtZohbXFr3U7VKXXK/lQ45MEcer4ev4rIirl0C5onIuRxFAHdu+bZ
	 M246aN3XS63Sj+ERXT+/E6o5F8+GBJkXvyXy/XuHt3gtgjkk0m7x+Imcm6fKGGzMU8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 258F31F0156F;
	Sun, 13 Dec 2026 08:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150901;
	bh=XIerNJSzUK4dgyAyopvmdtEhfoZdhQP54BtefgtzVxk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oP8F6apzrRjfQLzdtyrUFLIoEvqoyyMsoPfT9s82DsCo2ShG2dWolBHTe9fwnaJf/
	 uaRH51nBr9p4z9e22X4ENk9kEGVXR/UjBsqtcTyKMgYJO1AOnMNGYoBhOWFaJyDCCM
	 zK8X21dY/eWZ4GGLABUuvrs98ItObxeQ64nL/yj+ZyNC/HjR4m9qyCkpRLkHk/xEOE
	 +XJZFRJX37BJGJl97pQ6pBYRrxUjhjzF9JRsI0DcBczt58L0JNJ4l9HfWULYOljinv
	 019B60S+4cMsBmSDQTJpymwJ81LgEaHV3zwBLGud3CuMj8RWHDJEaAvGFipnOPO7wU
	 3URcoCJJiG2ww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A3E0E533C0;
	Sun, 13 Dec 2026 08:34:48 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:55 +0530
Subject: [PATCH 11/11] ASoC: mediatek: Add MT6983 sound card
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
Message-Id: <20261213-aries-audio-v1-11-686258d9d0d8@yahoo.com>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
In-Reply-To: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150884; l=7985;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=eTRAQnMYo+SHqHxbn1O0FEZKLL90YCVEla8xpR5/EK0=;
 b=ZqvlZ9XHE0FBkhHSoV/QI/lSNcqCaENe30F2E5tzbr5/rVxRZRPJb7UPYrAbHw7M6gMrTvIwZ
 AkvcbiRKu28B84iPr6ke1fgPN52KVIb3AFXf52sl7t8p+gqOgOvzQ14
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
 sound/soc/mediatek/mt8192/mt6983-sound.c | 199 +++++++++++++++++++++++++++++++
 3 files changed, 211 insertions(+)

diff --git a/sound/soc/mediatek/Kconfig b/sound/soc/mediatek/Kconfig
index ff2869641a35..1d9310f6a9f3 100644
--- a/sound/soc/mediatek/Kconfig
+++ b/sound/soc/mediatek/Kconfig
@@ -322,6 +322,17 @@ config SND_SOC_MT8192
 	  Select Y if you have such device.
 	  If unsure select "N".
 
+config SND_SOC_MT6983_SOUND
+	tristate "ASoC Audio driver for MT6983 boards with TDM speaker amplifiers"
+	depends on SND_SOC_MT8192 && I2C
+	select SND_SOC_MT6338
+	select SND_SOC_TFA9873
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
index 000000000000..acd01b209c33
--- /dev/null
+++ b/sound/soc/mediatek/mt8192/mt6983-sound.c
@@ -0,0 +1,199 @@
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
+static int mt6983_capture_startup(struct snd_pcm_substream *substream)
+{
+	int ret;
+
+	ret = snd_pcm_hw_constraint_single(substream->runtime, SNDRV_PCM_HW_PARAM_RATE, 48000);
+	if (ret)
+		return ret;
+
+	ret = snd_pcm_hw_constraint_single(substream->runtime, SNDRV_PCM_HW_PARAM_CHANNELS, 1);
+	if (ret)
+		return ret;
+
+	return snd_pcm_hw_constraint_minmax(substream->runtime, SNDRV_PCM_HW_PARAM_BUFFER_BYTES,
+					    0, SZ_64K);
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
+		SND_SOC_DAILINK_REG(playback1),
+	},
+	[MT6983_PLAYBACK12] = {
+		.name = "Playback_12",
+		.stream_name = "Playback_12",
+		.trigger = {SND_SOC_DPCM_TRIGGER_PRE,
+			    SND_SOC_DPCM_TRIGGER_PRE},
+		.dynamic = 1,
+		.playback_only = 1,
+		SND_SOC_DAILINK_REG(playback12),
+	},
+	[MT6983_ETDM_OUT] = {
+		.name = "ETDM_OUT_BE",
+		.no_pcm = 1,
+		.playback_only = 1,
+		.ignore_suspend = 1,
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
+	for_each_child_of_node_scoped(np, child)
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


