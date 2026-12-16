Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436967;
	b=V9IBdMJjfWZ9SACJyGaxr6NjXXh1zyupa+TTfs3GDNj3o/8DQlrELpPN7hDiZ6ue/gDP
	 RSHvcxY3bswsxNnMqQhd2/jzpd/KIZsXxuRSdlKvUqMLDdVFJI/jsc8WjuSoTlhWLYhhg
	 1WhwqivZq2jwdDc6HVv3W3Og6qhJ7zIxEiv6BRCVGoV3wds89exrnjLB3AO9rF26s8xvE
	 wRs9AyMB174EIlEP7xcWK3u/MSfa86uWW8kvgeCOaDmGoiSlY7pwGTs/jcwVig6nGnikF
	 H31VyblAgGfplX8S8BTVRFFdPR8j4vu6i5FSLoDCqiJ92LmN1NNPWenRso+NyZcUXnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436967;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TzVbJLUAe0MpZmqabB4TF0c4NscIXXM7cLJGc1JQge4=;
	b=e8Lyf8w2uWgh3y1a1iLKLGMS/f/thKJR321lFTx7zojPIkSRObnmHqYRqPDQ3rV1qaAl
	 QUXhKVTjvspX3gSN1rrUX3EA2lkSCQhqAe/tIfhI7mTGjnbnx2LSJ7obVRDWke/ckRj2Y
	 Yo1fXOXWaZhMv82P8K+kREEe4mnG5Y3NpGK5n6JGGyUMOhP+UVvzDpe9mWeK7r4Zf3POE
	 7ZTLJOWbsVDquHq7FMwC8TfVtKMzVFzNmbiCt3ZCpHcXWnVP0/UyDlwtbzXJK+t169ebo
	 4Rhyp0OXcB7s4DdzGWqvLZijjyNika+1f8tVexSkCuj48djFVuAXwkdTydZ133UJGtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9izgDKv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29BC606A6B0;
	Wed, 16 Dec 2026 16:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9izgDKv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797436967;
	b=u5dD+ZUoy4rSQ4046iRlUDjynuDHmShzsPAwk0HicnTSvAHUPksmdN0LPI3Pj8u4Iqxe
	 W3hOiWfQk5kIjcraOHjNmuSs00S+EK2p6uDYVubWSKOL2NYdwrFqWyprPEiGtjnqV02CE
	 Mn79v5IgOMoLjv0sHk2Q6eijFGb7Qk2zAs6p7bzC3rNWWgsqEyjc57bLIYsXNHuDDZNjM
	 gRGW1bRxBWjgT+k/76ZdIuANBLZqBMSWErhoHNNOzTSP0jT1trOqerzuhqNxsOKas/5YH
	 MOIwGdvmZV3BYCnFck9bY6wQgt/8KlZ1HFUxzd32eUcAprI29P4oXugJqOszSnM6LPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436967;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TzVbJLUAe0MpZmqabB4TF0c4NscIXXM7cLJGc1JQge4=;
	b=ycMoYnXkJlJQF1wz9+M1kXMk3WcwxhqkvmJRJJD12JbtKlNHFYSqUYtusEPzStyhMz6l
	 JjU+S9QJV65RfD6vUxgI1SDZQ3jGIFqQEHHGdcK8fsb682y/H12XxRHBsbuLgigjnEKZs
	 CD/EbqvRqcolW918hsx7oo/go1pqRagR6Adc0xuFXwJJpWmQgfz/NjRy0YgWuBwAyHahS
	 KcnA0oSadtwDDz6sxITYTXzgeZ/uEI9BEfYFF7SnCrAjPSuVBvv4cCaP/+NEzMaR768ca
	 uRRxAyFzAkfLs5OVllrmeczglPV/+wiICYVC6leEBHMmIGPRAS+vpCTp6gkofLx/SbQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 907601F01577;
	Wed, 16 Dec 2026 16:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436967;
	bh=TzVbJLUAe0MpZmqabB4TF0c4NscIXXM7cLJGc1JQge4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C9izgDKvdTm1w1KRhP8WGJQcYE3S+bh0poW1703h735H3IqFClwyu7GOP8XyyhCGe
	 S+O2wXYK3vlWziQJx2fjm8WUjN6wEPf7bmBpxadmH7kukGaPW38argPNJN6jQr6n52
	 SNqyEYB/je3A37eQT9imnxTvvmPnJKJ7y9mrtLF0kLVgsXfDqYw7CkP540ME5jvE8s
	 bXXskyQSFtYCUONRSdmm8/5S3iN6B9UDGNMzkTbV7HEkOoH2orR0/KlrVTojreFUUg
	 cb0/gHlfWJT+6Zo0+b9P5s1abq6gZMyF9F+iIS551NwkjAim/0qDqtmh9m4zQNRKw0
	 Z5yMzPn25sfwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 20DBA547ED;
	Wed, 16 Dec 2026 16:02:46 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Wed, 16 Dec 2026 21:32:52 +0530
Subject: [PATCH v2 12/14] ASoC: codecs: tfa9865: Get the chip data from the
 match table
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
Message-Id: <20261216-aries-audio-v2-12-1bfa21fab238@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436961; l=4397;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=yXn9vQsQ5KSpyHI5sUplYCzsv1of6BdUCCiIXDZZEKQ=;
 b=UKsFgBQOrpyhfN1PhyrQUcpZwkrdhZNeHjUBUGxM3H+L9tyVJqUhAeRoU1r9E/+VTOOZzMpXO
 clgIOmDS4xrBLwb7E8d7BeJuNGxjLxmAITAUKSqGNb2FhgvHN3pLdHY
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Move the identification and initialization of the TFA9865 into a
callback, and take it, the regmap configuration and the component and
DAI drivers from the OF match data, to support more chips of the family.

No functional change.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 sound/soc/codecs/tfa9865.c | 75 ++++++++++++++++++++++++++++++++--------------
 1 file changed, 53 insertions(+), 22 deletions(-)

diff --git a/sound/soc/codecs/tfa9865.c b/sound/soc/codecs/tfa9865.c
index ca1a458e6f65..37d51769a9a6 100644
--- a/sound/soc/codecs/tfa9865.c
+++ b/sound/soc/codecs/tfa9865.c
@@ -64,6 +64,14 @@ struct tfa9865 {
 	bool unmuted;
 };
 
+struct tfa9865_data {
+	const struct regmap_config *regmap_config;
+	const struct snd_soc_component_driver *component;
+	struct snd_soc_dai_driver *dai;
+	/* identifies the chip and brings it to its initial state */
+	int (*init)(struct tfa9865 *tfa9865, struct device *dev);
+};
+
 /*
  * The amplifier is enabled only while the output path is powered and the
  * stream is unmuted. Enabling it before the I2S clocks run makes it pop.
@@ -322,13 +330,53 @@ static int tfa9865_init(struct tfa9865 *tfa9865)
 	return regmap_set_bits(regmap, TFA9865_SYS_CTRL1, TFA9865_SYS_CTRL1_MANSCONF);
 }
 
+static int tfa9865_b0_setup(struct tfa9865 *tfa9865, struct device *dev)
+{
+	unsigned int val, devrev;
+	int ret;
+
+	ret = regmap_read(tfa9865->regmap, TFA9865_REVISIONNUMBER, &val);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read revision number\n");
+
+	if (FIELD_GET(TFA9865_REVISIONNUMBER_FAM, val) != TFA9865_FAMILY ||
+	    FIELD_GET(TFA9865_REVISIONNUMBER_REV, val) != TFA9865_REVISION)
+		return dev_err_probe(dev, -ENODEV, "unknown revision number %#x\n", val);
+
+	ret = regmap_read(tfa9865->regmap, TFA9865_DEVICE_INFO, &val);
+	if (ret)
+		return ret;
+
+	/* Only the B0 init sequence is known */
+	devrev = FIELD_GET(TFA9865_DEVICE_INFO_DEVREV, val);
+	if (((devrev >> 2) & 0x3) != 1 || (devrev & 0xf0))
+		return dev_err_probe(dev, -ENODEV, "unsupported device revision %#x\n", devrev);
+
+	ret = tfa9865_init(tfa9865);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to initialize\n");
+
+	return 0;
+}
+
+static const struct tfa9865_data tfa9865_data = {
+	.regmap_config = &tfa9865_regmap,
+	.component = &tfa9865_component,
+	.dai = &tfa9865_dai,
+	.init = tfa9865_b0_setup,
+};
+
 static int tfa9865_i2c_probe(struct i2c_client *i2c)
 {
 	struct device *dev = &i2c->dev;
+	const struct tfa9865_data *data;
 	struct tfa9865 *tfa9865;
-	unsigned int val, devrev;
 	int ret;
 
+	data = i2c_get_match_data(i2c);
+	if (!data)
+		return -ENODEV;
+
 	tfa9865 = devm_kzalloc(dev, sizeof(*tfa9865), GFP_KERNEL);
 	if (!tfa9865)
 		return -ENOMEM;
@@ -353,36 +401,19 @@ static int tfa9865_i2c_probe(struct i2c_client *i2c)
 		usleep_range(1000, 2000);
 	}
 
-	tfa9865->regmap = devm_regmap_init_i2c(i2c, &tfa9865_regmap);
+	tfa9865->regmap = devm_regmap_init_i2c(i2c, data->regmap_config);
 	if (IS_ERR(tfa9865->regmap))
 		return PTR_ERR(tfa9865->regmap);
 
-	ret = regmap_read(tfa9865->regmap, TFA9865_REVISIONNUMBER, &val);
-	if (ret)
-		return dev_err_probe(dev, ret, "failed to read revision number\n");
-
-	if (FIELD_GET(TFA9865_REVISIONNUMBER_FAM, val) != TFA9865_FAMILY ||
-	    FIELD_GET(TFA9865_REVISIONNUMBER_REV, val) != TFA9865_REVISION)
-		return dev_err_probe(dev, -ENODEV, "unknown revision number %#x\n", val);
-
-	ret = regmap_read(tfa9865->regmap, TFA9865_DEVICE_INFO, &val);
+	ret = data->init(tfa9865, dev);
 	if (ret)
 		return ret;
 
-	/* Only the B0 init sequence is known */
-	devrev = FIELD_GET(TFA9865_DEVICE_INFO_DEVREV, val);
-	if (((devrev >> 2) & 0x3) != 1 || (devrev & 0xf0))
-		return dev_err_probe(dev, -ENODEV, "unsupported device revision %#x\n", devrev);
-
-	ret = tfa9865_init(tfa9865);
-	if (ret)
-		return dev_err_probe(dev, ret, "failed to initialize\n");
-
-	return devm_snd_soc_register_component(dev, &tfa9865_component, &tfa9865_dai, 1);
+	return devm_snd_soc_register_component(dev, data->component, data->dai, 1);
 }
 
 static const struct of_device_id tfa9865_of_match[] = {
-	{ .compatible = "nxp,tfa9865" },
+	{ .compatible = "nxp,tfa9865", .data = &tfa9865_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, tfa9865_of_match);

-- 
2.56.1


