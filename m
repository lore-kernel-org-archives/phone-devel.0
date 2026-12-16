Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436968;
	b=YFsMwXBGxEQDfqU3p5H8sBQCHVoT2a8HSnhWWT0Uj2nqkKnUzVw1XdOBkVNKCBF7tXIU
	 Wooq2Otrg6KMy+gVAM0oEbl/pDJSzpHUWEi41i9S1xHtmsgqHI6Dp4Tf/yvAQwmaNtVj8
	 WZtNEobKo6S+LNgwy/H7yVt7tvjwEC6ngaAWtVYZs22Hh3A2xMcQ6THhtOvyxsPqIL66I
	 S8P+Yj/VW83uB0wjkPrGQ2RlXpE1hlIRknqwBY3lFtWNvDGAOn02uVQjksDbi6Xx6i3/H
	 BQvECxA9xgySDXWXiMXNfUDLY0Emsa6mlvSwCnvYDnc7McYkigYV4nWob5UNj4vkhEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436968;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LEmmQEWaz9ktvJDgCvYVJtCFI/RK0emtzIB4TQnQMcY=;
	b=eP4VK9aB+aWcUNELsy0ODDT8/VhJsw6FMZwdYMGsESgFnuBUZSC0U64s/fxz2twm174J
	 VBugxOpR6Z3FLZJhbLSei9sJXFKiZmjtkhY8RRMB7SDeoqRINsoduOWpWCe+0Uk1KQiMz
	 5j7QwmYAl2CKgUpQS/2NI6xi2u/T1dud1Ro9h2BP+B7q+M6MzIJ1Wb6dezH+/bGbDGJ9n
	 qZjeK5cBWZcNPYDwnJCKFZFHHFS86fVZdzpvruB0kdYtXfjiu1hZ86jmpaR/+dodg+F/o
	 LqEjUfahB16SGJBbpYIVYwlg4pDxSBRHy4g/XCqc7K4yQfFPFq2sWMw8undokxHXlaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hey5luAo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CDA1606A68F;
	Wed, 16 Dec 2026 16:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hey5luAo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797436967;
	b=YLCaTWkIJCHxaOMK1Bn8k5lCT0CjmsLuorQU2in5vPC4rxMoree75I+DT5je9q7PHmTX
	 lLGpGv7t9D1Rvw+pJqCXfFniR/z5UCaAWW2b2YT+OFy0ZzBRRHfNpvlBvhP7YjRR0poFI
	 0+gwif495QrynabNnNCUMfOu3I/Vb3Y9klBTHqbxcP4nYA8EANNPR3ONkSqWcD0kXkK/x
	 y2YlqQ5t54ZVo/O5Hveraf3HRuhosLAqWfJtWMqEd7VMoWVH9pdiOHlYL/9f/qVt7uHhN
	 ul+oC4i9qFRgG3RYWrnNnn4gdE5giIAI+8vlks8axOrh3AAsWslMXN8L+HMuX+FGd7A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436967;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LEmmQEWaz9ktvJDgCvYVJtCFI/RK0emtzIB4TQnQMcY=;
	b=UzW+BVrdbEtx0bJq/6UeDgs8vnE0rBx0tlysamLXPQkZwGTRqBIA922iGART5uBRur/+
	 Kx5L674Ye1ESJdhyEhfnDNuiZm9p4MR22et0sfQCXBmkJWsuShVcO5+ZDWniPsW/Y9Kd1
	 7lyZkdfzU/NProufOeOZWxVz6pJXy9xV3mI5iPB6M7qe1n9vw90qwqvmCsp1JMD/X0ShM
	 rSTs1czxGxtie73NhBrSkHuJNU6/GPT+lB0CGoaBKPJr1gbTDAy6G68jIZO30aiOVw30c
	 9kYI/I6RpQdCN/X84rQIpguax73L9OLKnoiGSUfBqlcCOQBMvtj1nzzc+xmUPHyvLBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B11A91F01567;
	Wed, 16 Dec 2026 16:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436967;
	bh=LEmmQEWaz9ktvJDgCvYVJtCFI/RK0emtzIB4TQnQMcY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hey5luAoZhFytnEkY1KVyAg1evsBtxWV2GBC3RY+D93VHBTCFU0f50IfOcXuRGT51
	 BWDuLrzs9jkEOSU4fnLGk+fXGoT1S3+ra4AkuLiskoIbWd9U9Nhr1Q9fc62zs+VZFv
	 jfVqG0bvVxLgvQig6mqwU4BXm6azxBfJ6wssZ9RKa7R6z8jXmem2TstGeKH1c5DGak
	 GX28Gj7WrknEQX8wpgHHyc9wsw9+dqtOp7pn0UaMk5ZhbyoaaiaLB6JIg6K3evRKZd
	 kMrJJZm5b0ygxxWJPGODhlvIsokqCtUgNGRpCXH/KV3p1B4mzRvxfLCbvO8DvadGD3
	 +BU2KZ7lPoyHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A62B547E0;
	Wed, 16 Dec 2026 16:02:45 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Wed, 16 Dec 2026 21:32:48 +0530
Subject: [PATCH v2 08/14] ASoC: mediatek: mt8192: Allow a private regmap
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
Message-Id: <20261216-aries-audio-v2-8-1bfa21fab238@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436961; l=4614;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=v7htkxizxiPEfp4a/McfHYuKxa0EwsNQ+RWbccjqvIY=;
 b=cXYZON26ZF6e4MXkQ5fM8FWDZASvLDOBn015+943qgCHvKej//lbK1Tb9Gqe8YEtql1QfAIVm
 T3H8wityw7iA/vAjJ10QVTgRf+CNeSp5X8CE+yMnkp3P3OVK7+ObQ/U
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
index 688d51487c42..02974b47b961 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
@@ -2239,10 +2239,27 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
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
@@ -2252,12 +2269,20 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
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


