Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797699211;
	b=uI4uggOHEtrTO0ApOeTwXLvIk62yvoX4NDptOsT6mnq+uUiCwSrapxTcrg+cFsnp64wd
	 VlV4114gPCpQbdVPc2XvCDVJe9lJtvAb6w9U/Xcns36DKDc/9hXl5tn9pTYzP1LTDZGDo
	 44G6rLl1nyog6pezhDdlD1ljlYGffXJLzDYNCc1WhczsYOINThnoYSv5waeMc+5/oAcE1
	 04DrUP24YAgAlfk0Dlnab09EPOn34+2BMpMAD1jNcHqbFqIT6iPdc3voryUZHuf+DNzrW
	 H/oQuiki6RPo3NysQ6ldbErgwp4GYGi0SLGMx5wlUsf7GulqevLLq9lDnp52yqOcMpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699211;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+KBd3Jipdbn/P8dgs+7u2royTRv6PVlt9XRwvxZwjG0=;
	b=cQeK7hP85ZOd+eq9OJqD98QmG2pulVQk6SpBTZ0dQ3o5UhlSNcxXPKSfewU5HEJ91Q5i
	 QXKLE2MK8nD41yz4KKkkvaLWVecUf+ObjF5jMU1qUpCZ46mznkDWbi1K4sLb2O+8eAzi4
	 +tCS+0JJP5NCm+UXCGgfDsbo4j72HGp5K+hWQQJGV+0X8Mxd6b0SA/LIp9QS6IAjRrTwZ
	 MwxuAct5lLIVfb5bpfAsydRMprojM9MfbV3JK4l5Tqc5O22GD6XJCcsT3X4tUZdTq86fv
	 gliYf55a30DOF6mD7HYN4mey45a9ZdUHwTh5skhdL9nt160wjFbEQa4Hj85YfLmp05A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOvnqwjT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDB1606A32F;
	Sat, 19 Dec 2026 16:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOvnqwjT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797699211;
	b=I5avCEjpJPPqY5FVNT6l/Sreq8HIc5tTrt7ncUDE04C++NvriGJNkTzmQ1XMgfedzXcs
	 IdQtABCp7aIhyTDdMpKLs3Goj48kUQlzXiLua2fMLR2gGQVdyGlMlVqBusZO/AzBRyaVR
	 j08d83oI16YSqfFF4M08sQ0/ofp22DtEhusd7o9pT4mS6tsmb5KIE3IDoD5dcv8X1U1jw
	 SfA2nXP6cN542RQAUHQS3Q0sJeHYADFoKlsmVOIUElDOKdJlWb6lMO5PJaL/egHJ3JH3Y
	 RsKFtaCjnNk/g5Z3kloNEHXN+taknVF5LfzOszVpj4wgw7YbbU4EUSgmIjPlBSqX85w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797699211;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+KBd3Jipdbn/P8dgs+7u2royTRv6PVlt9XRwvxZwjG0=;
	b=Z1z4JMA6D1Uo/mQx7zZTXx7pM3WHmyusTtFGpLevG6J0WpRby8lqznalklAPCHYH7SwS
	 ezjzF/k5v9ryoSZRJJgJfmKl6B3/TPt3uOcgVw9RBGxi/Re2Dvj75olgzeK0/rANyXFeJ
	 Lw23MJ3c6bEv5uKHAUYE30Lw1ZvI5HijyplvQ5CK8XLdlAlQ5xoM73d3kw6oqS/fUHqHz
	 rUIQRdTr7GeGTIcT5EwuX/e1nQIcJsahqogCwUSalueU1s0eua8Y0djnEfzZq6s0Hz5FV
	 7Ea9AWNutQkDZrCuZGb0nftgcVxfcYBelEhkZukjm+42DS/FGj4Y8xzSxAWe/SPlcNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 963541F000DA;
	Sat, 19 Dec 2026 16:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699211;
	bh=+KBd3Jipdbn/P8dgs+7u2royTRv6PVlt9XRwvxZwjG0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BOvnqwjTCt1Z72jAjgY8V6kyW+HxbZpypPhvSRkxh+BAdVxS1oZkQP1Kdf97JuLpK
	 1PrC0F498IhfXSzDZiw9JfQSgbW5R8b34P2iUhN2f++o4Vr1ScSa3FSP7peqFY/cPS
	 MjgN5e8V8vLlzEM8utaZ+J8+EdavExFAS22+swyP1EiVqZAftSWRxMdlOI49KNG7TS
	 wOVNbK6NjuRkdfG+PDe68fB932F+nw93QgB1m+B2l6eIbfn14YRw8Ti4nVo58iV8L6
	 tjpXJ29dfAFdMmyhuAT0mxvd0HSxRxg8Tz7bV/MjKNtU0w7WVTeJdcchKhSLBjrek2
	 YVHaCU43ojjeA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2714B55955;
	Sat, 19 Dec 2026 16:53:30 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Sat, 19 Dec 2026 19:52:34 +0300
Subject: [PATCH v3 1/2] media: i2c: imx258: Add wait after enabling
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
Message-Id: <20261219-imx258-add-reset-gpio-patch-v3-1-73b646022b18@mainlining.org>
References: <20261219-imx258-add-reset-gpio-patch-v3-0-73b646022b18@mainlining.org>
In-Reply-To: <20261219-imx258-add-reset-gpio-patch-v3-0-73b646022b18@mainlining.org>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ondrej Jirman <megi@xff.cz>, linux-media@vger.kernel.org, 
 phone-devel@vger.kernel.org, Muzaffer Kadir <muzafferkadir@mainlining.org>, 
 Rudraksha Gupta <guptarud@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797699208; l=834;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=9BdcLADNzn5UE4Axf9Us26Q2q7BmAvUUhQX+zRqHyKQ=;
 b=4h8turrJuPtL6nlcsIswhz/FbcTFIzij2Xcx+Nt/87pJ3iRWcAemwrU1HCp+BbiI8v+Jji7oH
 ER3Ulc35KlNBd6XD6a45Gg+25AG94oXyAVUEmLU1QYuZ9VliFtn2mrw
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

After enabling the sensor, a 0.4 millisecond delay is required before
the sensor is ready for CCI access.

Link: https://lore.kernel.org/all/apF5oxsCf7MJt1lk@kekkonen.localdomain/T/#md6a0411e81a2e3a563c935348f2fb4f3d52df64f
Tested-by: Rudraksha Gupta <guptarud@gmail.com>
Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 drivers/media/i2c/imx258.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/i2c/imx258.c b/drivers/media/i2c/imx258.c
index 14a8089653b6..81b1e14320e7 100644
--- a/drivers/media/i2c/imx258.c
+++ b/drivers/media/i2c/imx258.c
@@ -1131,6 +1131,7 @@ static int imx258_power_on(struct device *dev)
 		dev_err(dev, "failed to enable clock\n");
 		regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
 	}
+	fsleep(400);
 
 	return ret;
 }

-- 
2.56.1


