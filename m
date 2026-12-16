Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436965;
	b=u94XkjkXZlTGNT62fnL0NGbN0DrNMWmorG21E5MWWRiW330Hm6Pm72k/xhmYTLpzHq9Z
	 z503Hq3siS1X3kIZ/SdsNQt5qd922KkN2dql7k8EGe0qmaVhldNedjdeyW7dHovyeQyyO
	 lywu183k8vcaMak5PmAfvwALl8OQ8QFThye/xkYU3OHzxxKdssMEkOsd+EM9XwT2bjGWc
	 di64X/RHK5vN+ebrUqQJbaTMD4l3jYRLiTpECFTmuNsKSZXeSFxk+Qk1NPHxxAVHX4TO4
	 JaJvjB3c98FY5Kc0Gj2G5jm47OEEtZPjmGPhkNiVU9eZcnpucNsYZ08azfoEqIR7YPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436965;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tNsIC1QFCZlo/j87Q6ngtrkRHXHb6S+5eO0sYF5ZOrE=;
	b=anhFeP0CK9CYIVUXfeYn0xmKundcIl0FoN1+4xPszTFM+zdHwXa3Kx2Ko7qz30uzy5IT
	 0Nk759GT1aHJepsHBdHGLCA4kK9VOAGwImXcVZ7+nAcdUUWFaNtJk4vA6R3fiT+Ayo9X/
	 /WyTpcVc0tCeb5Hk8LYgK0qYehHbt1edMSm+Sb5/G6ARhzJnGfYPhT22GZ+58b4pWixbw
	 EJJzDQy/DX9gOL9JiktIczozUETKa/hKoIntzsc/ar+btoAUiMePaiUuw0k+u7pntxhbo
	 d+nEYLC9RXpqHBf2xzaL+Oj/HlLGvkivoi6It/rQyCevJIAYZ19DEkq90qTLHGKLLYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVA3dcqY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30DB606A333;
	Wed, 16 Dec 2026 16:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVA3dcqY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797436965;
	b=NUoCgwGedZC+tgzISkWSGfjdvHUHN0f1pXuAAXI2cfCXvTmLI91wvQamQ5/Te2J26wc9
	 kiOLjxsVKBdoTq42kwSXCjUgCw6TyBb226TnX4yqFUjBRvfFjxI6Ke3PaLmp5BQ5bxGJb
	 IkHPN6gu56tyysxWM63jYCNkh7a00jI7QthhoGuUETGA3VaLZbRjwjvgpVK6eW1a3dx1Z
	 4IEk+RgQtihnAvsD9V4ft8jEZwdTWHtqdzvatvzztF6Q68zeeYxnKNcwdgsaojLJtkGwm
	 iyN9N4R4chvStVn187kH/2bLiPsUeHSR+rp3cLKs35F3lw1NcAE6dijNXMiHazlhiZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436965;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tNsIC1QFCZlo/j87Q6ngtrkRHXHb6S+5eO0sYF5ZOrE=;
	b=xiLGE+4ppZS47Lq8mvf3iRmisF1+Cojnf8S3uj7fKFJX2NLj8Nr+WixVVd8VL2ikzB6b
	 0GEkWqeQ+MW3UdKOJDFTYtqzZHM2BBkjQvNCKl7yE0gQ/ZRN5jXysE2IEmvITPxfQNYLv
	 pGNJfPxfVB5ccvMMBt0RhDQ0slLtd5KVOxz+T7iwq7wm2F6BBofJDME1GrLyQZm5OE7ix
	 2iLCrJlYtTwlgiDk86Eco4MXljpeqXxUfEIsgWFH9yN2/pt83pKY5nf5EpcgHAncBXpon
	 3C1J3WMgOQhU+yCjL7fzn0/wjn3v6HtAkcaAH8QelbvCggnDf9XpP+tj91xJisvZ2NA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5403D1F01566;
	Wed, 16 Dec 2026 16:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436965;
	bh=tNsIC1QFCZlo/j87Q6ngtrkRHXHb6S+5eO0sYF5ZOrE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JVA3dcqYevmV+1ePBEya8ik21ry7tl0CiLer6eiz5pKEjmjL7Q+I7n6HhNnnUNpo7
	 2uREA2BsWwjIwm+0KmmecfmIhrVKhoQLya6H/mK7W2LbSP7p7gyNCXSH/it6cmh1A6
	 qgS9IuOmK6eql6FYAhuO/NJroen9L8/hUfJmCHOWq8l/j4go7j1+v/PxJ/RWwfDiSk
	 ftPomXQNYYIPJrJBhhS8vTzhcPrp6tdxF7iL0zYXAAQzzVLNL0at2PGPqQJGerDKEr
	 D+hm8+7jI17RUvPdxM2N81Awq2fPAOH8xc1DZ6iLbKBSWVtC/pXuUQis3R0TnxKI/2
	 bxIdZmi2J51MQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D5ECF547C9;
	Wed, 16 Dec 2026 16:02:43 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Wed, 16 Dec 2026 21:32:42 +0530
Subject: [PATCH v2 02/14] ASoC: mediatek: mt8192: Restore the AFE registers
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
Message-Id: <20261216-aries-audio-v2-2-1bfa21fab238@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436961; l=2490;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=GdQJj68Btz6K46Oh1AKRxCHjSr8WFB43bkwDnweMiHc=;
 b=fA7J439tW9m2a7WR857V7WSdc1TTRXYjN/Zr4Z3d0wrBYUDTd+NbC1e93iKLu3oyuIv2Vy+bL
 NwzfLLEHaasA0QuTUHMSrSHMqQ50T+fZgxYrtZJm25m0iXaM0sel/ul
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

Force the runtime suspend and resume in the late system sleep phase,
after the card has suspended its streams, so that the registers go
through the register cache like on a runtime suspend.

The end address registers of the memory interfaces are volatile, so the
cache doesn't restore them, and a resumed stream is only prepared again,
not set up with hw_params(). Write the buffer addresses back on resume,
or the DMA runs past the end of the buffer.

Fixes: 125ab5d588b0 ("ASoC: mediatek: mt8192: add platform driver")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 sound/soc/mediatek/mt8192/mt8192-afe-pcm.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
index d8d75b0b8bdc..ac3d719e62e6 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
@@ -2322,7 +2322,37 @@ static const struct of_device_id mt8192_afe_pcm_dt_match[] = {
 };
 MODULE_DEVICE_TABLE(of, mt8192_afe_pcm_dt_match);
 
+static int mt8192_afe_resume(struct device *dev)
+{
+	struct mtk_base_afe *afe = dev_get_drvdata(dev);
+	int i, ret;
+
+	ret = pm_runtime_force_resume(dev);
+	if (ret || pm_runtime_status_suspended(dev))
+		return ret;
+
+	/*
+	 * The cache restored the memory interfaces, except their volatile
+	 * end address registers. A suspended stream is only prepared again,
+	 * so write the buffer addresses of the open streams back here.
+	 */
+	for (i = 0; i < afe->memif_size; i++) {
+		struct mtk_base_afe_memif *memif = &afe->memif[i];
+
+		if (!memif->substream || !memif->dma_bytes)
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
 static const struct dev_pm_ops mt8192_afe_pm_ops = {
+	LATE_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, mt8192_afe_resume)
 	RUNTIME_PM_OPS(mt8192_afe_runtime_suspend,
 		       mt8192_afe_runtime_resume, NULL)
 };

-- 
2.56.1


