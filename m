Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797454814;
	b=S0WTfbkZXGEU79dp/KLEL0/lQsejKRsufbU+p2gwMPdY///jwipur4kKDVuvtdnSzlKG
	 26RklMtwNhDpGVyKchdRQXV6BkS8eIGWPJ/8Yyxiw0hZ+qEV4Dp4vBR35nzWtKDt2Zbe+
	 AesnsLsVlgQZEErZ+FIuxWRazWBkK9b6aUAZu8HRMvsKuyQN8DVJUddspVhp5fU56IhyG
	 YypmufR18XbNVR2P2xl9ZqjD2Q08PEAE1hFl0WD93b4wI0qeuCcEEghidyvwS60Npjnx/
	 oD9+PYgK5fsSppm3FWjnL5qXjGTA1F/2foZl8cd0bva03t1LVcwaZAaRGivQdUjO7Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454814;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tKC7ixANmCG+q5mwkDGX41AzKsG1Q6kUdmN5BaqZgIE=;
	b=fb0xPalxOJh7tfYRfalOt9wLCB7lfOHp8P9M+rYCfzKgWWK4aI6ETNmZdp/roVPmy8gY
	 Egy+wLS1IXU+FJT5Y7CFXlqCLGCjGyZrFEVNopHOWKymI9zGUXgpwvSedx7qBOsAUWjHx
	 Po7zx/Xw8aPWAZMG4McIeoy14VWKI2oJZEfPqVALJUtqTk+eKsgXas9CxpykQKUqgWj7W
	 zRIQIzBAtgTj9rFeqwd+xvDO1Q2cHj8DyUraOy4d3q80334r4onwM6iaAgEtx8MLY1M9A
	 QbfX/s2glhpWUMMm/QJQJtXDpANe/uJIdxsuthNJtWc3DGaPswwN4OMZXp+p26MQ9+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1FgUPAe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06D8606A33F;
	Wed, 16 Dec 2026 21:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1FgUPAe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797454814;
	b=dBFBbpUKwH+9pPmyTJ8a+02Ta1FtEZlDFkv8i1CmteHh6Ozoco//Z88fZGEfEK6mP7Wx
	 8g2Lh1ZKkbmHZaa4k1cG/TH27cxdLTh+gv4tRMTejM4gp2tkkHqj/Z/7Xkns5cdd1b5Oj
	 er9lkdoPhNLhe5ZpwN7rYThvSpV1gPCFH/VqBt+1KOUyYef05+Y1Yllrj/a51/mntYpD7
	 QcU9tPA3TpDEZ/XSAIzPb4eCSlduSN+NUEJn8MXXICBe30y0EqhuWlHd1RQMsyYFZ0Muw
	 aRzttAh34iu6NTwsRhhp2HB7GsnpZJPmuQiA/hd6+dXpjUdW0WWgyzgthbG6mKt5t9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797454814;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tKC7ixANmCG+q5mwkDGX41AzKsG1Q6kUdmN5BaqZgIE=;
	b=3Kta1pTdEUP17L8GBEqDbXPzJzoZRV/fXvg0sGfgT5ERizbZh2CwExwMiC/WqqfdRv7J
	 G2mNPpebW0fEP/VfI7pM93NisLYfL29mRQqr2GaPyxL63EiM8xwjwldYLX3p91geb4T/t
	 SqouQKtQeLPxxi+KO8S8mfkK8Rr1U80Qmnb5Zjxo8a3xzpcS860S99ZEjFVLPY1aALgBR
	 Mt3qZjnEydS9zA0O0cDQCr9yofPYUKrfMCpahdmx0ey2lrcNicg/a6i9DyFr3o+T32VhN
	 LIwxJn81BwK4Y+v6N3Kw8Pq04dU+7FF717XbslrcvD/LX+EdSdIHjE+vZVPxwhT9Lug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B1C001F01566;
	Wed, 16 Dec 2026 21:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454814;
	bh=tKC7ixANmCG+q5mwkDGX41AzKsG1Q6kUdmN5BaqZgIE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L1FgUPAep/gBxHr948JDms6lwhC64QHhF7InyB6v5Hx5a8yitx9NRY00Nua8pzk5H
	 lHe2ow6JZRqhxidvhs503wmq5lszT4oFspzAtTpAKIXK0PmNroi/ks/U6P8DVgFSlA
	 6tIuiXyEmOg7b/Mm7jzrPnuXVoC/iG9Qayr4pqIyxhqnGkFNrtrXCZsmCrr/D1q7zJ
	 AL7GVutS67SJq+rLPEFpR6ow/Ic6z+FJBy0ExujPCVBDpw1/KRF/i8BCKBr++2K1t6
	 wXAW88X8U4/7QMBZThL3U8JEqtG+YlaFOO0LHgSJUQjD81hJDaVvit/9iuC+x3SLTR
	 NVZoDrLODLq7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3CF49548FB;
	Wed, 16 Dec 2026 21:00:13 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Thu, 17 Dec 2026 02:30:12 +0530
Subject: [PATCH v3 03/16] ASoC: mediatek: mt8192: Restore the AFE registers
 after system sleep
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
Message-Id: <20261217-aries-audio-v3-3-d756b6ec56c3@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797454810; l=3722;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=2NjBWrP/gagJeHp8Z334GFacPM+oBTDouXd0LFbD+is=;
 b=xbk92WQY5ozZwo/ZmfnmRsw1dt7rZNngkDvuwFvISi1C+e6BMi1KhgYH/Tvz8rvpYMQxF6anA
 Km2zvoQ/IBqBf7yYCfrHwPju1Kp//LoH7XG6iJ8Z4PJu9Szp5nXqJmY
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The AFE only has runtime PM callbacks. When a stream is open across a
system suspend, the device stays runtime active, so its registers are
neither cached nor marked dirty, but its power domain is still turned
off. On resume nothing restores them, and the resumed stream doesn't
move:

  mt8192-audio 1e100000.syscon:audio-controller: hw_ptr or hw_base = 0 err

Use the common mtk_afe_suspend() and mtk_afe_resume() component
callbacks, as mt2701 and mt8173 do: the card calls them after it has
suspended the streams, and they run the runtime PM callbacks, so the
registers go through the register cache. Cards that don't suspend
their streams, like mt8192-mt6359, don't call them and are unaffected.

The end address registers of the memory interfaces are volatile, so the
cache doesn't restore them, and a suspended stream is only prepared
again, not set up with hw_params(). Write the buffer addresses of the
suspended streams back on resume, or the DMA runs past the end of the
buffer.

Fixes: 125ab5d588b0 ("ASoC: mediatek: mt8192: add platform driver")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 sound/soc/mediatek/mt8192/mt8192-afe-pcm.c | 46 +++++++++++++++++++++++++++++-
 1 file changed, 45 insertions(+), 1 deletion(-)

diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
index c3ff1567bcb6..49daf9e4b844 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
@@ -2159,10 +2159,48 @@ static const dai_register_cb dai_register_cbs[] = {
 	mt8192_dai_memif_register,
 };
 
+/*
+ * The card suspends the streams first, so the registers only need to go
+ * through the cache, as on a runtime suspend: the AFE stays runtime active
+ * while a stream is open, but its power domain is turned off.
+ */
+static int mt8192_afe_component_resume(struct snd_soc_component *component)
+{
+	struct mtk_base_afe *afe = snd_soc_component_get_drvdata(component);
+	bool suspended = afe->suspended;
+	int i, ret;
+
+	ret = mtk_afe_resume(component);
+	if (ret || !suspended)
+		return ret;
+
+	/*
+	 * The end address registers of the memory interfaces are volatile, and
+	 * a suspended stream is only prepared again: write the buffer addresses
+	 * of the suspended streams back.
+	 */
+	for (i = 0; i < afe->memif_size; i++) {
+		struct mtk_base_afe_memif *memif = &afe->memif[i];
+		struct snd_pcm_substream *substream = memif->substream;
+
+		if (!substream || !substream->runtime ||
+		    substream->runtime->state != SNDRV_PCM_STATE_SUSPENDED)
+			continue;
+
+		ret = mtk_memif_set_addr(afe, i, memif->dma_area,
+					 memif->dma_addr, memif->dma_bytes);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 {
 	struct mtk_base_afe *afe;
 	struct mt8192_afe_private *afe_priv;
+	struct snd_soc_component_driver *platform;
 	struct device *dev = &pdev->dev;
 	struct reset_control *rstc;
 	int i, ret, irq_id;
@@ -2293,9 +2331,15 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 	afe->runtime_resume = mt8192_afe_runtime_resume;
 	afe->runtime_suspend = mt8192_afe_runtime_suspend;
 
+	platform = devm_kmemdup(dev, &mtk_afe_pcm_platform, sizeof(*platform), GFP_KERNEL);
+	if (!platform)
+		return -ENOMEM;
+	platform->suspend = mtk_afe_suspend;
+	platform->resume = mt8192_afe_component_resume;
+
 	/* register platform */
 	ret = devm_snd_soc_register_component(dev,
-					      &mtk_afe_pcm_platform,
+					      platform,
 					      afe->dai_drivers,
 					      afe->num_dai_drivers);
 	if (ret)

-- 
2.56.1


