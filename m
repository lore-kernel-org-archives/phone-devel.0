Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150901;
	b=Q3wN81FckZ6dlbLyoOlZ774tJ6OY8cxGSASsLpERK7W+rJOPAf82RxqP5PUKcKtVT+Vs
	 ymEPbY0FTsVcumr7XHUz+AOeVsLTCwlP+O47XjYFDEarr6ahymDT6wVWdtI3zp7oL8GJM
	 A2q5/XzFVGJVlipp9kHwx8M1pmx8i7L5ZK21ZkTpE9SpHBgyZHdNOZZztP2CZArt6QdHR
	 eBEzikZyklXlXQz2BHGENglb6DJ1mFdjoTIxU209CtXo7+tjben643KYPrsIBVyJR5fL0
	 xWmIjzDpVNqkhXWjXntCC+/2JOGZMTLzOvvfAzWKA6nNEoTQcBOLVOsRPl7x17On7Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150901;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ss0Im4potHEay+3ma8nzMF/bm6o5YN20wB13ebSrE4g=;
	b=kt/cpP06i8It0Xuj5R9brY4XFC9IDaDmcDdm1sYbgJnIcUKDJvclNw7jtk6xnQn7GJC+
	 gu5SvndkXgSqfL4wQY9r8clIclMjfbdsuQY+8hUqaoOD3mPzCzbmmUbh5IQxZcsAqcS7U
	 a/sZ5lvYOJrW0np+M8pjNxNgv0zy8r1e26XHNdEhcZApX8FNI/CzNqEIXQBlGqtREjW/+
	 qMRG75bgMUyWQibGHV19+kMtnUtAj9Ahyrx1VVqJQlgXNVVU2yyvmzdiXV1nfVilPB8Qt
	 dqyeMd1WaMAD1ucYcVYXITk5CEwwP9IjFb9hINPHEXvLt4I40G6y01zZeTiXI7f+GhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWw3mvip;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D9A607E1EC;
	Sun, 13 Dec 2026 08:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWw3mvip
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150901;
	b=j43OUtmU5+yV1wyWfGaiIoXxGMuBhC1uythBY3TVizbaK5Us82FrqtqcGNlMvS7RSQFU
	 vXNSko5JGAoL8f4F/zrc1ePcuQIkzJ+xHD8TrZpBVxdhVyzG++WdGlFvaFKnCoIVHI8G0
	 uvTtjkyejrIILu3ZEtaoFpUCnUxdMHzx7TN7LNW4mummB+WY40f9lggULyvyaFJUgOB2T
	 c8YFsetR0n9QEFWssCI8bwWbWQqyqsawoUcraoM0UhRYVTfvCNVXGr1TDC3PjZ/G7TJdp
	 9aPSJYkVEA78seSHA++/UPvDE03ur5208CV8qkwZGH1QI9MmvcwNt8XYbLuwXWEJCig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150901;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ss0Im4potHEay+3ma8nzMF/bm6o5YN20wB13ebSrE4g=;
	b=j7CNjUKWo1Noy3aqB/P/5H1dgRe3MfBm/kUv4AQM1VZyFCV5oR0YObUeF0A62nqCVaXX
	 J18fw6w7a6zW0jvTuZwbk/HLKIOp4nYFkzIUuJyheDz8Fh2+hkVqqiQZJS1Kxp7E7Wyvh
	 2zT3rFa6D60rolIR6RCXIBAqLL5FmpT5p5CJl+W2VwMalpGan9h3wykAOa3kYBS1sgoq+
	 Eptm1vLtT6Sana10z2/cK7hIovMrHanJCP8BHyCziiW1GdnWU//ccOJMyhIW2M/++BjDI
	 i2/uNIbYpkmjYhjqVfDxnaMsDOSAzCJkMpexE0peZKY61iIO2wohKbShgK/8yv3DvXg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 19AF41F01D63;
	Sun, 13 Dec 2026 08:34:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150900;
	bh=Ss0Im4potHEay+3ma8nzMF/bm6o5YN20wB13ebSrE4g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EWw3mvipydwW7ufM/2d+N73EtkwWSfNcqELu03A81BBjqIt4c7dngZRaWj0hpG3rK
	 ogxso43EEEC0y+y4B9ZTGk6E2TmuuCPXVtQT7BLtMoCWtwi8fMjyYfQsOC9l1pOOfn
	 Jzqa+NLX0QR+qKtQWEEbN5+5cquexIFT4C160zmfNs3AREUXXkYSgos6M1q2he1jqo
	 ofvzwQ/z4kJQQZVSMiUO9cTPEIDE/aYUXz4+uaf3p01XjpTaNE28QTDs0+5TSbV1w9
	 pt+mzWKRyh+wGcyicP3NQa+5IA0Rl2bPgkxKoA+birkdL3Vm2t9T1MFFASqnU4KH2m
	 dRWosFvWWrSMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9B90F533AD;
	Sun, 13 Dec 2026 08:34:47 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:50 +0530
Subject: [PATCH 06/11] ASoC: mediatek: mt8192: Allow a private regmap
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
Message-Id: <20261213-aries-audio-v1-6-686258d9d0d8@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150884; l=3748;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=b3akyuJ1nSinxKNLHERpsA3EmTH5QpHTEWLwWfuepkE=;
 b=RaYnkIFXWfm+ER1W4hjUR/g4/AtvnQnTGgjmKXOPPpRCXvieXcfcWkKq8AqLahsQqtaT5qBM1
 wF7KxOAjBP2DUG5J4olPh7P8uEKuzxZ06IWS4PBmbEn3FBcIn6wbe2b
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
instead.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 sound/soc/mediatek/mt8192/mt8192-afe-common.h |  2 ++
 sound/soc/mediatek/mt8192/mt8192-afe-pcm.c    | 42 ++++++++++++++++++++++-----
 2 files changed, 37 insertions(+), 7 deletions(-)

diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-common.h b/sound/soc/mediatek/mt8192/mt8192-afe-common.h
index cb22de200276..c9ef63e25d16 100644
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
index ca955a02005b..042499929322 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
@@ -2168,6 +2168,11 @@ static const struct mt8192_afe_data mt8192_afe_data = {
 	.has_infra_dcm = true,
 };
 
+static void mt8192_afe_iounmap(void *base)
+{
+	iounmap(base);
+}
+
 static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 {
 	struct mtk_base_afe *afe;
@@ -2227,14 +2232,37 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 	regmap_config.max_register = afe_priv->data->max_register;
 	regmap_config.num_reg_defaults_raw = afe_priv->data->max_register;
 
-	afe->regmap = syscon_node_to_regmap(dev->parent->of_node);
-	if (IS_ERR(afe->regmap))
-		return dev_err_probe(dev, PTR_ERR(afe->regmap),
-				     "could not get regmap from parent");
+	if (afe_priv->data->own_regmap) {
+		/*
+		 * The audsys clock gates live in this register space and are
+		 * written through the syscon regmap of the parent. Keep our
+		 * cache out of that regmap: in cache only mode it would
+		 * swallow the gate writes done while resuming.
+		 */
+		afe->base_addr = of_iomap(dev->parent->of_node, 0);
+		if (!afe->base_addr)
+			return dev_err_probe(dev, -ENOMEM, "could not map registers\n");
+
+		ret = devm_add_action_or_reset(dev, mt8192_afe_iounmap,
+					       afe->base_addr);
+		if (ret)
+			return ret;
 
-	ret = regmap_attach_dev(dev, afe->regmap, &regmap_config);
-	if (ret)
-		return dev_err_probe(dev, ret, "regmap_attach_dev fail\n");
+		afe->regmap = devm_regmap_init_mmio(dev, afe->base_addr,
+						    &regmap_config);
+		if (IS_ERR(afe->regmap))
+			return dev_err_probe(dev, PTR_ERR(afe->regmap),
+					     "regmap init fail\n");
+	} else {
+		afe->regmap = syscon_node_to_regmap(dev->parent->of_node);
+		if (IS_ERR(afe->regmap))
+			return dev_err_probe(dev, PTR_ERR(afe->regmap),
+					     "could not get regmap from parent");
+
+		ret = regmap_attach_dev(dev, afe->regmap, &regmap_config);
+		if (ret)
+			return dev_err_probe(dev, ret, "regmap_attach_dev fail\n");
+	}
 
 	/* enable clock for regcache get default value from hw */
 	afe_priv->pm_runtime_bypass_reg_ctl = true;

-- 
2.56.1


