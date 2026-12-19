Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797699211;
	b=cHsnEqn32sqjdx9FUUwf4DU3eoHE5+WjIIeq86trgtzBZD6J+7pcN1LNv1lzX8PojwXl
	 cmvmp7paT8deyhRCarGugC1zkHUyiWLJZc2WZZKx++XOlxB/XxW5yhu+rrwfKxbXTgm41
	 vyrxd6DqQM6/X6h0aHhSc7b0xOdW8htW9Rsopev1xUpk2GeIEStxixSu7BZnOoty5I9Gt
	 t4ZfFHli0SeIA3CCykQk8YfX9lpabaghoemDe9Y0VC1GlPOE31kD7eRaouDjRiytEFZ4Q
	 B6DmS70EipY8G9pOcjfTyYNoNDTUdbGiaAGjE7Ua0jhn/AfP/WOr90Gl0U5Ft8+yzDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699211;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X+bYp3mh6Jpp91gvPKJT84NfEeRBcDyLPpXMPfXqprI=;
	b=nPmh9xrbK8VnD/gwxp8fJ+5Pwyve8Ff6LEeagLKLAxE2P4kaG7kT/6FTvDOktIvcBC48
	 JKGCrwFhbLaMRmGAErzyjYAlnnFIvkB48OOEW+nSOdOsllX9drlSNujvshn7RFwCnxdYc
	 J1K08EOe3nax9o3STDOsTlIw7w7MyiDmkhq2cdjbhNdGcI3953v6wTto0aTAH34HYRsSa
	 erG9DLgLu/neO/8KSIqXFkm8AQiCBcI/pBAch9nQNKIPcobGa68ZBt5aAY6IHUSzGWaNV
	 BYuOJLzC1i8zjgv0NbHFCn8gzlvBjV8gv70k4KY6ryV/o3/vETQIFiiTlsxJU6fNTiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfzW8Fvc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA3F606A338;
	Sat, 19 Dec 2026 16:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfzW8Fvc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797699211;
	b=zjYlxtCqCPDxX8tc8Ei3bbanuWYi3wKHUcFDnshcY2UcPHQtojcf0huYChhEr53ObtdF
	 phEWVUR4jg/7qs7xRGQbcND/tAhehZo7L0GUHTGBuinigwAos65JG6HRprOgMK9NmWOG2
	 y67hlQ8VQbnxBTRkW2WLd3tA1zujYRGmeNyaqD5YXhgbUUwD9HMwGbYItSw68/x9w/Q3I
	 5Z40PUJpf4JVuCyEZkTXDyYqZ55Ht5Cs4n4q4xJdDBKHlhd73OBm6zRPsR5TYj20JSBri
	 /Qo6VoKsF5sa40DmaTokxbB8343ISuWjmEfJKCDGTzvJ/to+Eg/tk3pEiUP5UxZt4Rg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797699211;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X+bYp3mh6Jpp91gvPKJT84NfEeRBcDyLPpXMPfXqprI=;
	b=gnh4GrpdAL8X77Kti+lY8tNoRaYCSbxYt6pcI75BXK9OWDtADkqKM9HB2r26dJ3W6j3l
	 QTDUiPWYaqXCBVSbQ8TCtMU0cO8YwnhCCocvjrZuFol6qOGo2m/aMmXtPWibtWIsI/EpV
	 XP/qr2ZNimrlK6XQAq8dS4FR31S1+wDNPWqWbTg3nymK9PEAXHJNV+x4dQNXo2fOzfqjT
	 3MGfIG6yPfKQRLwIweiDUvXoZacg13cAprgXcv9LILOeZJtT+dcVcsZtTswPkx4sKZ5Uj
	 xTsQq1EVHgdQxMvUHFnEHPRXJXbrwZ8BkhKR/8Lo+d42CpvMPkp0F/VeK9WV3Z8aKsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE4E81F000DB;
	Sat, 19 Dec 2026 16:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699211;
	bh=X+bYp3mh6Jpp91gvPKJT84NfEeRBcDyLPpXMPfXqprI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HfzW8FvcOur2Hv8hoh/dkIu8wRVXuEUD86d50HmMEEqSNbco2gd7DC1aD7x6LH8PW
	 3dxzwU5gMYTyQOi8gCRxFT3xXWYY4BQL7+X5R6HXq1O41vsWPweZi029RBsYY7h8+T
	 e60/aAxuI8OG4cs/1/n64SGShDc6EJvm7uXYhG/MeA9vRYxqHocsukSBg1bJ3YVCLW
	 52wlnMXqevBJyVY2RFBARYdc15sCqbiPBHvqEdoP8Mn845evI5Uq5DXTh//cwAvp9B
	 hidg0iLUMW1BceGORpojQ5vTjPdZc6jet8tHxi7UPSb61YLcYsZngH388Ke71yvJHf
	 s93w22DotHa1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5EEF355961;
	Sat, 19 Dec 2026 16:53:30 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Sat, 19 Dec 2026 19:52:35 +0300
Subject: [PATCH v3 2/2] media: i2c: imx258: Add reset-gpio support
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
Message-Id: <20261219-imx258-add-reset-gpio-patch-v3-2-73b646022b18@mainlining.org>
References: <20261219-imx258-add-reset-gpio-patch-v3-0-73b646022b18@mainlining.org>
In-Reply-To: <20261219-imx258-add-reset-gpio-patch-v3-0-73b646022b18@mainlining.org>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ondrej Jirman <megi@xff.cz>, linux-media@vger.kernel.org, 
 phone-devel@vger.kernel.org, Muzaffer Kadir <muzafferkadir@mainlining.org>, 
 Rudraksha Gupta <guptarud@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797699208; l=2369;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=u1IRotU35g/9pAS0FNnn09gNGwXAatLmXghx0wJTMAU=;
 b=WnhwpquMvMEzL5rCXBBdXUsRSfDr/NEcSj5D5TwVu5DwTYGolPNLEfMVsgZH2GHr43jK0x5qc
 9A7sjnWoESxD3qaMMV38MOFur9++tdAXC/6ovMNbcjQRixueHeL3M8N
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

reset-gpio is already documented in dt-bindings but not implemented
in the driver.

Tested-by: Rudraksha Gupta <guptarud@gmail.com>
Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 drivers/media/i2c/imx258.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/imx258.c b/drivers/media/i2c/imx258.c
index 81b1e14320e7..aeeba41c35e6 100644
--- a/drivers/media/i2c/imx258.c
+++ b/drivers/media/i2c/imx258.c
@@ -9,6 +9,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/regulator/consumer.h>
 #include <linux/unaligned.h>
+#include <linux/gpio/consumer.h>
 
 #include <media/v4l2-cci.h>
 #include <media/v4l2-ctrls.h>
@@ -681,6 +682,7 @@ struct imx258 {
 
 	struct clk *clk;
 	struct regulator_bulk_data supplies[IMX258_NUM_SUPPLIES];
+	struct gpio_desc *reset_gpio;
 };
 
 static inline struct imx258 *to_imx258(struct v4l2_subdev *_sd)
@@ -1129,10 +1131,23 @@ static int imx258_power_on(struct device *dev)
 	ret = clk_prepare_enable(imx258->clk);
 	if (ret) {
 		dev_err(dev, "failed to enable clock\n");
-		regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
+		goto err_disable_regulators;
+	}
+
+	ret = gpiod_set_value_cansleep(imx258->reset_gpio, 0);
+	if (ret) {
+		dev_err(dev, "failed to deassert reset\n");
+		goto err_disable_clk;
 	}
 	fsleep(400);
 
+	return ret;
+
+err_disable_clk:
+	clk_disable_unprepare(imx258->clk);
+err_disable_regulators:
+	regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
+
 	return ret;
 }
 
@@ -1141,6 +1156,7 @@ static int imx258_power_off(struct device *dev)
 	struct v4l2_subdev *sd = dev_get_drvdata(dev);
 	struct imx258 *imx258 = to_imx258(sd);
 
+	gpiod_set_value_cansleep(imx258->reset_gpio, 1);
 	clk_disable_unprepare(imx258->clk);
 	regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
 
@@ -1385,6 +1401,12 @@ static int imx258_probe(struct i2c_client *client)
 		return ret;
 	}
 
+	imx258->reset_gpio = devm_gpiod_get_optional(imx258->dev, "reset",
+						     GPIOD_OUT_HIGH);
+	if (IS_ERR(imx258->reset_gpio))
+		return dev_err_probe(imx258->dev, PTR_ERR(imx258->reset_gpio),
+				     "Failed to get reset-gpios\n");
+
 	ret = imx258_get_regulators(imx258);
 	if (ret)
 		return dev_err_probe(imx258->dev, ret,

-- 
2.56.1


