Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436967;
	b=X18t9yiETdrVMVkp64STv67lih5XSRzvQct9/VS0Sb8jlz/ow6vEomJTMNzA1Joh4QaY
	 58Xr2m1QVUCIS7az6K+sDk1wSlxa6XNbnv3ypgdS+MitFs5rELY5/2IuGbJsDHa+/zKgH
	 lVeWZRZockBVaaxq0r52bQ6a8PMfZqwzp5uONHrKSTb6CNwVYiiJiqilVJyRYmOnAxo6q
	 NvFzxMTClUg3J1mJlGsvW4GzTMBhm0roP+6sC+F7jx7D11uVlvHRglgySH2G5E/rylkur
	 DIXPBcBIDUKRYdCDlzvknP3BbTcyjf1z7aekG6nFuKMCu73Irdshh61AYOUbNwjQMzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436967;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k0moIm1l0ZDPX7Iwy8fAh2JOZPVlW9D/OpAGMZQthbw=;
	b=BwiY7jdWWak2LR9jlzbejXUDTnifwusOdvATqi3MBRq58XA9hoLWeSB7dEPwmD+XZ/fJ
	 VsZBayJ1Ub85WkqR+0ZZL/yu9b8NswUDx/PbPoQ/pDNR5JhpjUJjcHtp0NEv3g8gVRQc8
	 caLr/7HYITkd6syst8XWoZdkAWnbGNulIJFO10UhQ/sXbE76VdQif3lX7eKQ+td7FkWI6
	 fYVeITi30CsA6EgVoDFB8DA08ze5oLlZc3ZDm4jbP+bxCTZlItrM7ZDElvdNkb9Uy5G8Y
	 fVkZyFuIReu/xqZ2Zw+s6VXNqv08TMxsg8t5JCtbD7V6T6fBosf3h4qKRpTIv24Ks0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xth2KVjO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63EAB606A683;
	Wed, 16 Dec 2026 16:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xth2KVjO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797436967;
	b=okTBg+cPa4JieUswkYGLZndMQ9wLwAW7K3Jlobj8yhhwpH5D7eOJLJubiDBUeTQMzSLT
	 NLrj/NXlGoqFuiM6HWEUC6fsPToLHwpkw/aeKyGfyeDaY2tQRlAb3NOSZeQ7cjV6+I6sr
	 KYDLw6jVGDGQsP9FpYECTwC5IKetXkxG7Q2mHzCC9jjcNXyyyGbeNShfUs3PWsh/KBN1v
	 aKniXAG0t1eFcw/QbOb08yIrAVCwjnEuPe+JyLj0w5VnnrRgT69picDWKl/DtDctTCjOJ
	 BjU5cu0V9+umsCfZnKJibBv128Kln+hMsmeckttZdKcC5HJlGsPInbPYuWpTRO2Awuw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436967;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k0moIm1l0ZDPX7Iwy8fAh2JOZPVlW9D/OpAGMZQthbw=;
	b=gyc6V0SYVZGkVfcEdekDwdG+shqX0nrV7HjaYPV2bPjg/vsAU94di5K5EEuB6hIbnHyX
	 qJK2MdOKIjJJM3suLu1vnFMjJjCKW2gjj7a5ix0m+YU/PhfQQ2H3tFqkVhvUwK/hWcHqO
	 KJRzohCGRnK9xExMq44fOxF6byLBQz09kHKhrPlXo0uI1T4RdqXFLp6kIZQQcSOdet/yE
	 HvaEdAzZS3/l21LnIKL4z78tgpTv4lfuMCyzFtje5BmmsJFog1pG1xuTRXzWYEqwzLuA6
	 u9qM+nv63YpFjmyPGWWSvSv1ZCwXRCHgf7j9/fo+ZcyiqcsiCeFrKDdC5stx47HLGmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A79A51F0156C;
	Wed, 16 Dec 2026 16:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436967;
	bh=k0moIm1l0ZDPX7Iwy8fAh2JOZPVlW9D/OpAGMZQthbw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Xth2KVjO/FVB9UgZ0lakWF6FliOtgxq3j7NERqASqOq4t+cTeAanHGQz+Xjoh1zdi
	 5rzvtcZRTg5i6smQSWs4LNY0xssJhhMydZd2r58WKXonBc1HfbEn3PDNk3D3iT8OgC
	 lRLPc5DRx4vj0/wc2ftU88A3kGLOuuX9wUP/ITJFse+UTmxIVn/LlfE3ytCsTqYgO1
	 w+bi3MZaOfXJEoi0PV8B8FmO/Q6ByBtDtZBRhpJq0XRToj2aCkQ7V4e1ssiGFVospu
	 PO7ZQTa3iDrfBwBZdIpPllCYmVgbuJT0bSo/cCGgV3FN4RhNOzYqsTAuUOo5zjQlUF
	 g4uERIYAKmCtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 00FD5547DD;
	Wed, 16 Dec 2026 16:02:45 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Wed, 16 Dec 2026 21:32:47 +0530
Subject: [PATCH v2 07/14] ASoC: mediatek: mt8192: Add SoC specific data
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
Message-Id: <20261216-aries-audio-v2-7-1bfa21fab238@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436961; l=7127;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=y2Zb2PoIfmje7VppwkyZm/YChrbWSJaHIquySjEHSe4=;
 b=NDpNpZVxRZqbVb0INVgTK3B6Tc0sqop3w5k43NfLFXnlKtfY1h/vpsucVki30a5c2MNhtgp0A
 SEsXt0tXhnXBBnLN+OjT7W0iyd0ihis1mxOyw4DzNi5SFzeLGkKCwTy
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 AFE is close to the MT8192 one, but has its memory interface
enable bits in a different register, more registers, no audiosys reset
and no bus DCM control in infracfg.

Add SoC data for these, and use it instead of the MT8192 constants.

No functional change for MT8192.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 sound/soc/mediatek/mt8192/mt8192-afe-clk.c    |  3 ++
 sound/soc/mediatek/mt8192/mt8192-afe-common.h | 16 ++++++++
 sound/soc/mediatek/mt8192/mt8192-afe-pcm.c    | 57 +++++++++++++++++++++------
 3 files changed, 64 insertions(+), 12 deletions(-)

diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-clk.c b/sound/soc/mediatek/mt8192/mt8192-afe-clk.c
index 583ea4c48332..74dbec46e7aa 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-clk.c
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-clk.c
@@ -689,6 +689,9 @@ int mt8192_init_clock(struct mtk_base_afe *afe)
 		return dev_err_probe(afe->dev, PTR_ERR(afe_priv->topckgen),
 				     "Cannot find topckgen controller\n");
 
+	if (!afe_priv->data->has_infra_dcm)
+		return 0;
+
 	afe_priv->infracfg = syscon_regmap_lookup_by_phandle(of_node,
 							     "mediatek,infracfg");
 	if (IS_ERR(afe_priv->infracfg))
diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-common.h b/sound/soc/mediatek/mt8192/mt8192-afe-common.h
index cd5630f26615..8c08ac6a6cab 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-common.h
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-common.h
@@ -127,8 +127,24 @@ enum {
 
 struct clk;
 
+/**
+ * struct mt8192_afe_data - SoC specific data
+ * @memif_enable_reg: register holding the memory interface enable bits
+ * @max_register: highest AFE register
+ * @has_audiosys_reset: the AFE has an "audiosys" reset
+ * @has_infra_dcm: the bus DCM of the AFE is controlled in infracfg
+ */
+struct mt8192_afe_data {
+	unsigned int memif_enable_reg;
+	unsigned int max_register;
+	bool has_audiosys_reset;
+	bool has_infra_dcm;
+};
+
 struct mt8192_afe_private {
+	const struct mt8192_afe_data *data;
 	struct clk **clk;
+	struct regmap *audsys;
 	struct regmap *topckgen;
 	struct regmap *apmixedsys;
 	struct regmap *infracfg;
diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
index ac3d719e62e6..688d51487c42 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
@@ -14,6 +14,7 @@
 #include <linux/of_address.h>
 #include <linux/of_reserved_mem.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <linux/reset.h>
 #include <sound/soc.h>
 
@@ -2111,9 +2112,10 @@ static int mt8192_afe_runtime_resume(struct device *dev)
 	}
 
 	/* enable audio sys DCM for power saving */
-	regmap_update_bits(afe_priv->infracfg,
-			   PERI_BUS_DCM_CTRL, 0x1 << 29, 0x1 << 29);
-	regmap_update_bits(afe->regmap, AUDIO_TOP_CON0, 0x1 << 29, 0x1 << 29);
+	if (afe_priv->infracfg)
+		regmap_update_bits(afe_priv->infracfg,
+				   PERI_BUS_DCM_CTRL, 0x1 << 29, 0x1 << 29);
+	regmap_update_bits(afe_priv->audsys, AUDIO_TOP_CON0, 0x1 << 29, 0x1 << 29);
 
 	/* force cpu use 8_24 format when writing 32bit data */
 	regmap_update_bits(afe->regmap, AFE_MEMIF_CON0,
@@ -2159,10 +2161,19 @@ static const dai_register_cb dai_register_cbs[] = {
 	mt8192_dai_memif_register,
 };
 
+static const struct mt8192_afe_data mt8192_afe_data = {
+	.memif_enable_reg = AFE_DAC_CON0,
+	.max_register = AFE_MAX_REGISTER,
+	.has_audiosys_reset = true,
+	.has_infra_dcm = true,
+};
+
 static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 {
 	struct mtk_base_afe *afe;
 	struct mt8192_afe_private *afe_priv;
+	struct mtk_base_memif_data *memifs;
+	struct regmap_config regmap_config;
 	struct device *dev = &pdev->dev;
 	struct reset_control *rstc;
 	int i, ret, irq_id;
@@ -2180,6 +2191,9 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 	if (!afe->platform_priv)
 		return -ENOMEM;
 	afe_priv = afe->platform_priv;
+	afe_priv->data = device_get_match_data(dev);
+	if (!afe_priv->data)
+		return -EINVAL;
 
 	afe->dev = dev;
 
@@ -2195,7 +2209,10 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 		return ret;
 
 	/* reset controller to reset audio regs before regmap cache */
-	rstc = devm_reset_control_get_exclusive(dev, "audiosys");
+	if (afe_priv->data->has_audiosys_reset)
+		rstc = devm_reset_control_get_exclusive(dev, "audiosys");
+	else
+		rstc = devm_reset_control_get_optional_exclusive(dev, "audiosys");
 	if (IS_ERR(rstc))
 		return dev_err_probe(dev, PTR_ERR(rstc), "could not get audiosys reset\n");
 
@@ -2207,13 +2224,23 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	/* regmap init */
-	afe->regmap = syscon_node_to_regmap(dev->parent->of_node);
-	if (IS_ERR(afe->regmap))
-		return dev_err_probe(dev, PTR_ERR(afe->regmap),
+	/*
+	 * The audsys clock gates and AUDIO_TOP_CON* are updated through the
+	 * syscon regmap of the parent: take them through it too, so that the
+	 * read-modify-write cycles share its lock.
+	 */
+	afe_priv->audsys = syscon_node_to_regmap(dev->parent->of_node);
+	if (IS_ERR(afe_priv->audsys))
+		return dev_err_probe(dev, PTR_ERR(afe_priv->audsys),
 				     "could not get regmap from parent");
 
-	ret = regmap_attach_dev(dev, afe->regmap, &mt8192_afe_regmap_config);
+	/* regmap init */
+	regmap_config = mt8192_afe_regmap_config;
+	regmap_config.max_register = afe_priv->data->max_register;
+	regmap_config.num_reg_defaults_raw = afe_priv->data->max_register;
+
+	afe->regmap = afe_priv->audsys;
+	ret = regmap_attach_dev(dev, afe->regmap, &regmap_config);
 	if (ret)
 		return dev_err_probe(dev, ret, "regmap_attach_dev fail\n");
 
@@ -2225,7 +2252,7 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "failed to resume device\n");
 	}
 
-	ret = regmap_reinit_cache(afe->regmap, &mt8192_afe_regmap_config);
+	ret = regmap_reinit_cache(afe->regmap, &regmap_config);
 	pm_runtime_put_sync(dev);
 	afe_priv->pm_runtime_bypass_reg_ctl = false;
 
@@ -2241,8 +2268,14 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 	if (!afe->memif)
 		return -ENOMEM;
 
+	memifs = devm_kmemdup_array(dev, memif_data, ARRAY_SIZE(memif_data),
+				    sizeof(memif_data[0]), GFP_KERNEL);
+	if (!memifs)
+		return -ENOMEM;
+
 	for (i = 0; i < afe->memif_size; i++) {
-		afe->memif[i].data = &memif_data[i];
+		memifs[i].enable_reg = afe_priv->data->memif_enable_reg;
+		afe->memif[i].data = &memifs[i];
 		afe->memif[i].irq_usage = memif_irq_usage[i];
 		afe->memif[i].const_irq = 1;
 	}
@@ -2317,7 +2350,7 @@ static void mt8192_afe_pcm_dev_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt8192_afe_pcm_dt_match[] = {
-	{ .compatible = "mediatek,mt8192-audio", },
+	{ .compatible = "mediatek,mt8192-audio", .data = &mt8192_afe_data },
 	{},
 };
 MODULE_DEVICE_TABLE(of, mt8192_afe_pcm_dt_match);

-- 
2.56.1


