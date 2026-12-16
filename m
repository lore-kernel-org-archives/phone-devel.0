Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797454816;
	b=jbkN4K/1VuPdWqPbEkQ1IZVWZzDGmxnH6iMW5ijjXRvttOEdF+Gav/ocX5mKrLuv+4IV
	 9Mc+zEJkKjW9dcwrfO76f69NQjvN53QlIm2uWj3bLpE3T2N5iNMey2NLqyDMa6ksgki7w
	 yf/IJxhxkn4vJKVocvlXx+vbx1aDzT31II3DJCch1C/AwtiKxRNg180Gl37r4ncoWuRLY
	 KT1HGlVMhb+fl/puNkUOgbYElBKLBwUxjHz2+OZExK50INJnh4T4J61FkQ1Zj8ZvmUB8Y
	 8hO7/Xm4m+ltEWBOJQqNSupk8FMHEjVFvwi6ElVpMgKyRRATXjYIpTWo4cUpnIMJlMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454816;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w9NMTICgPPLDDMqXaCbjzm7i9PdDutHYbWCcMRNflW8=;
	b=uSerqiqJQ4cnOcW46QpEeSpg8Tulb9Opvv6XccZscejPRvym5cAPr/DWM+0vKGOXMeUH
	 s+hoU3/ou4aT1b9fO4f7Kye/+YDYYa7xUMHSvuKgERKj0z+4SW6d3S3gfvDOxufJ5mrT4
	 TZkPIQw1z1snOpIVkCNpKutV0p6us6wqoXNewq0Sd/fjAznD0btAcF4Wm2SqoEKcJxccX
	 Pg6GSrn7WeyAbptSnAPHb9VLd5Uk9Ty+ZkSmfqrvEgojuAcxFOJEnqRatNabZzt3PbZgO
	 gSnPk/bJGYdtmfekWlRDaiMPdL48hyXuJ3nM7PSqQamccIrn+1IvIBA37Obm87WRgTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwrNT9nh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B92D606A6AF;
	Wed, 16 Dec 2026 21:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwrNT9nh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797454816;
	b=rgpPC10KSKASRiZVD/dm+iQjsTZsKPsJa9tkAkr0xm0V0FC+fo8QVz7q7XrkbE0LvjMI
	 wJzVE/+sSI1r9oktQVlnVdGJKGtOTCLamjkalDlPpvFWdWKaBtBOJMhsEv7h8xDtUyoEn
	 BND0R3tWKQJFvzVyEO2q/FgNN8R9L2yykGze7jXtgOxY8VabctgpdDFgx20+wmHDrMaoT
	 UI/Y+vaUwzy3Xroqftc0J278r1rlS12EdZx4EQYiv1aAS041xKoi9Bih02Rb4jAI90GO9
	 pCDAmc19P5PfFNyx4434Z3yZo09QMwwnDt6b+EowF/RoMYPxqHifg0VCpCIpRfEu3Og==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797454816;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w9NMTICgPPLDDMqXaCbjzm7i9PdDutHYbWCcMRNflW8=;
	b=A2PeOKwBlYHyz94MxYMCHcGIMEdUc3GkSghU5LrcFAA3h0BjsQgD3f2T9baoLim8a9yS
	 E0axlW0L0548VSLuppdTUYrV4fDEhl8wSh/pgHiDGwdOlpQfSckqJ/sy1Na2EyYFMaeMm
	 mb5bmPiq+u9b3g1SPeDMiD84PTJQST4feQ8tKpcGCx9njlYzjQhCIZHuQXo1U5eS8nOav
	 7KC/T1Jilqu74Zq2NmHp6kXcRAjgiCYpi4/+FRYSaoUmPg3A7KWaBClwf835EKOipVrvm
	 Ph749GNUDc6MRSiX5yZVT+FLvfIFXO68lrg2B31u80r7PXl41fNaFg8uRiENY2Uus/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4A9951F0156E;
	Wed, 16 Dec 2026 21:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454816;
	bh=w9NMTICgPPLDDMqXaCbjzm7i9PdDutHYbWCcMRNflW8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XwrNT9nhPKeDviA6W8jRzeD4/GKrye4BjLrzeaLs1ZCuP1QeyYP4WihdaZSTOUXhT
	 j4oamHgIIivQyo+haVQhIWL+tXQAPnRkL+oj93+BIszZyXIQVOmAXLEi+10TadY7oF
	 /22RTolJbyST8TpWlRZrk7CcNzehtWS1kq7klz3cXFHu3xBtIQVVlUeM0gDNXVX2cD
	 C5CSeJcYcp1b8BNfTlqu9/nP3gb1uieJ8YBaZvRi5FMgYt/zZ/7lZ/my4R0XHI6Hi+
	 aZxnxmPVA01xorV/MhMJlwNYZJ79LIsYhxeXOvkAG07Qz5fE/l8FX1BcAtZ+hgBNpl
	 1oHrv2uKz87xw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CE5E454914;
	Wed, 16 Dec 2026 21:00:14 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Thu, 17 Dec 2026 02:30:19 +0530
Subject: [PATCH v3 10/16] ASoC: mediatek: mt8192: Allow a private regmap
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
Message-Id: <20261217-aries-audio-v3-10-d756b6ec56c3@yahoo.com>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
In-Reply-To: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, bui duc phuc <phucduc.bui@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, Stephan Gerhold <stephan@gerhold.net>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797454810; l=4614;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=f/60jtOuDU4B+e8tBTitC+VuMY1Fc9woNAXb23yihlI=;
 b=d5utrL+QeWwE6VEY6cm6VKKT/aJ/gldKunvoNG2HHlxhNaUcIoMjz3zrPomTAyrwZac1G9Ci5
 1XpA5o1+G3yBVHju8DwZSM1X6Kl/7Tnh7yYYAy8gWYtrxMhHn1kbioS
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The AFE shares the syscon regmap of its parent audsys node, and attaches
its register cache to it. On MT6983 the audsys clock gates live in the
same register space and are written through that regmap: with the cache
in cache only mode while the AFE is suspended, the gate writes done
while resuming are swallowed.

Allow the AFE to map the registers and create its own MMIO regmap
instead, once its clocks and power domain are on, since creating it
reads the registers. The AUDIO_TOP_CON registers are updated by the
clock gates too, and aren't cached: go on writing them through the
syscon regmap, whose lock the clock gates take as well.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 sound/soc/mediatek/mt8192/mt8192-afe-common.h |  2 ++
 sound/soc/mediatek/mt8192/mt8192-afe-pcm.c    | 37 ++++++++++++++++++++++-----
 sound/soc/mediatek/mt8192/mt8192-dai-tdm.c    |  2 +-
 3 files changed, 34 insertions(+), 7 deletions(-)

diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-common.h b/sound/soc/mediatek/mt8192/mt8192-afe-common.h
index 8c08ac6a6cab..6ccb739d7f28 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-common.h
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-common.h
@@ -133,12 +133,14 @@ struct clk;
  * @max_register: highest AFE register
  * @has_audiosys_reset: the AFE has an "audiosys" reset
  * @has_infra_dcm: the bus DCM of the AFE is controlled in infracfg
+ * @own_regmap: the AFE has its own MMIO regmap, not the one of its parent
  */
 struct mt8192_afe_data {
 	unsigned int memif_enable_reg;
 	unsigned int max_register;
 	bool has_audiosys_reset;
 	bool has_infra_dcm;
+	bool own_regmap;
 };
 
 struct mt8192_afe_private {
diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
index 40656725cdcc..46afaf29c5e2 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
@@ -2277,10 +2277,27 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 	regmap_config.max_register = afe_priv->data->max_register;
 	regmap_config.num_reg_defaults_raw = afe_priv->data->max_register;
 
-	afe->regmap = afe_priv->audsys;
-	ret = regmap_attach_dev(dev, afe->regmap, &regmap_config);
-	if (ret)
-		return dev_err_probe(dev, ret, "regmap_attach_dev fail\n");
+	if (afe_priv->data->own_regmap) {
+		struct resource res;
+
+		/*
+		 * Keep our cache out of the syscon regmap: in cache only mode
+		 * it would swallow the clock gate writes done while resuming.
+		 */
+		ret = of_address_to_resource(dev->parent->of_node, 0, &res);
+		if (ret)
+			return dev_err_probe(dev, ret, "could not get registers\n");
+
+		/* Shared with the syscon, so not requested */
+		afe->base_addr = devm_ioremap(dev, res.start, resource_size(&res));
+		if (!afe->base_addr)
+			return dev_err_probe(dev, -ENOMEM, "could not map registers\n");
+	} else {
+		afe->regmap = afe_priv->audsys;
+		ret = regmap_attach_dev(dev, afe->regmap, &regmap_config);
+		if (ret)
+			return dev_err_probe(dev, ret, "regmap_attach_dev fail\n");
+	}
 
 	/* enable clock for regcache get default value from hw */
 	afe_priv->pm_runtime_bypass_reg_ctl = true;
@@ -2290,12 +2307,20 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "failed to resume device\n");
 	}
 
-	ret = regmap_reinit_cache(afe->regmap, &regmap_config);
+	if (afe_priv->data->own_regmap) {
+		afe->regmap = devm_regmap_init_mmio(dev, afe->base_addr,
+						    &regmap_config);
+		ret = PTR_ERR_OR_ZERO(afe->regmap);
+		if (ret)
+			afe->regmap = NULL;
+	} else {
+		ret = regmap_reinit_cache(afe->regmap, &regmap_config);
+	}
 	pm_runtime_put_sync(dev);
 	afe_priv->pm_runtime_bypass_reg_ctl = false;
 
 	if (ret)
-		return dev_err_probe(dev, ret, "regmap_reinit_cache fail\n");
+		return dev_err_probe(dev, ret, "regmap init fail\n");
 
 	regcache_cache_only(afe->regmap, true);
 	regcache_mark_dirty(afe->regmap);
diff --git a/sound/soc/mediatek/mt8192/mt8192-dai-tdm.c b/sound/soc/mediatek/mt8192/mt8192-dai-tdm.c
index 8867389b2f7f..9a9e8c1137c8 100644
--- a/sound/soc/mediatek/mt8192/mt8192-dai-tdm.c
+++ b/sound/soc/mediatek/mt8192/mt8192-dai-tdm.c
@@ -563,7 +563,7 @@ static int mtk_dai_tdm_hw_params(struct snd_pcm_substream *substream,
 
 	/* set tdm */
 	if (tdm_priv->bck_invert)
-		regmap_update_bits(afe->regmap, AUDIO_TOP_CON3,
+		regmap_update_bits(afe_priv->audsys, AUDIO_TOP_CON3,
 				   BCK_INVERSE_MASK_SFT,
 				   0x1 << BCK_INVERSE_SFT);
 

-- 
2.56.1


