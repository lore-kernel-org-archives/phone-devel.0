Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150788;
	b=mtdJbhzwXlAookTxrk3Oba+PuMc7EPbEqOieN4oVNEWsrjlDwFr+xFyffVASth+5y+ZS
	 NvcVQmwSNyCGUhldNNlkYNJylSaPrkkT2xa1gKuwnCf92Egs5JFti9cLlga8Vr8Bs2MZp
	 1zylYsZE/fbNdOrjCTfGUiJe/oMQD3PfS9TEAU5VZkUGGU3PD32Rd9Ckp8HltiL3Kr8QK
	 rgmbImd707PVYgCCdihamLRUu8ic5tM5+fMR2rbbxezmV/3/7IxPrLiajMdRHNChvKZHg
	 IZvE7hTIreDGQEmse0vaFpl50wBUNf5L8ZGxN9fVD/W0cJt7cP/G9ghGUob0T+mfizw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150788;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SjmedTCE1l9hjZxTuoFJhmJAXxB7KEcLvuf951H+kKc=;
	b=PTdW9mBeKktQBLd4XeXpxcRRC08CDA5/WqxIjr+krWFOzJyBVDQkA8NaB3C9uEOcXZPR
	 Kmt2u5t4iEGGbnzb8IrNjAK0WJpdejwiVKSEU+3FlcO6d7ijBEm6W8yrKVkFU5eUw8YDZ
	 hw/6wiIgHHeyQhJIr2gYpXVgNofh5LpnJ7YyHTm/btcdwYkzIw45gCrno83D2CmKHt/Qy
	 f2mOS9XTjlPC6Gcc85JC+8OpIqkR2Dgybtcn06FE1NR4ykCYArNL9sUulsolE2IQD4uqR
	 KyIAAmwTKuUNH/kFpqcuXD5LRS9TLIvHnaLlDiTrh7RwnlpZs7javFJHXzqb0OEqqog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4FZuPEv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B700D60A3806;
	Sun, 13 Dec 2026 08:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4FZuPEv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150788;
	b=LILPrK0btATcvOIAsA1dd5m6Syg8YQBKgIcSV1Xs19pzyX2OF5KrOMvv9HSY3fknAixW
	 6LZ/RDBVqtYWmjWIXU/Yv93r72N9cjTFVtJH+5CmlnsWA0zx2unSFvNbLu10tezrAyYIX
	 nF81pKUYz0kBKbC4sED9YP+RSiidm7izXWBE5IH7yddwikQQSu9RF4ELzsqF/QcZqx46m
	 P2Izkh5OCDtqD7oMj+KW102brvEd7nmzGT1xfAGvFnxVbPbJtL1ZoysZ55HWevRf2NEkp
	 mRWTPlIVmzAMQqRFIDVVVx4sDEv3jaiCvjv21OTmqPWEOs8HqjLW+Tn7O/PAwKau8lg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150788;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SjmedTCE1l9hjZxTuoFJhmJAXxB7KEcLvuf951H+kKc=;
	b=kHP1CMwV0rFrLx9+F0POy3Gz2NZQ7eOicdEAnJB9nuhMoztRm0o3BOSsl5FSbkAGzzwF
	 4gQvwyUREz4NHZVgah4uO0WzgIie8GLntwdCPlGhO9LF9o7NQbcedNIOEkTV0PtUB4nqr
	 kMRyxMtsMRkSgPDupiwnzjWO9VWwr5i7IxHTGV0JQ/nPW8TjfQ256tUhQPF+J2s7LXh3U
	 M53KB2X6Y6HkZtCfLoht3g4rBHr5pIJXm01Tl3Z6ee37yO5uXbiHVRlXgEgyWbeRo2Q/C
	 SRba65Xi+8AxckEAlkBQkX441s5awTr3d2Uf91OPzBIjISiA0QjskaXQnNnLm5PNPHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF6FD1F01574;
	Sun, 13 Dec 2026 08:33:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150788;
	bh=SjmedTCE1l9hjZxTuoFJhmJAXxB7KEcLvuf951H+kKc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=b4FZuPEvi3TF/7/+Vb8ZaL8Z+8Gsgxwsx+hBHOcrSR6eyDhrdaJNcL9gIhkQuEIxW
	 +v7hDT+/ivD3JSOBtG2j8V/XIMff3ZrDQcn89emZv327wAyM19T0ONwCX8xSL8mgww
	 3AayEdLKuFsbtMIJE7F2g0u1lkLGiyEj8S0c3FZJ2P5MeC84W74B2P41vOba6U8kXb
	 /mSFIH4pGVz9zpyl+3TBtAZpXrTYg329yIVPvAqfggurWX0K2/YaM9QPD0suc6X8jV
	 oYTWt87ATPRD6Y7pQL4GAbLOXF6PE8YHSU9YsRdofxb4W9kRoUqFZxby0jqwps7wEm
	 Ih4WSppwUOsEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4BFF45329C;
	Sun, 13 Dec 2026 08:33:07 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:06 +0530
Subject: [PATCH 1/2] media: i2c: hi846: Don't write controls when runtime
 PM fails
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
Message-Id: <20261213-aries-hi846-v1-1-77c9ee8d1cca@yahoo.com>
References: <20261213-aries-hi846-v1-0-77c9ee8d1cca@yahoo.com>
In-Reply-To: <20261213-aries-hi846-v1-0-77c9ee8d1cca@yahoo.com>
To: Martin Kepplinger-Novakovic <martink@posteo.de>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Martin Kepplinger <martin.kepplinger@puri.sm>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150785; l=980;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=aGG8yqW1OYCqsuWBxBBeh7jzprgWxJ+xTr32bYJ3YoI=;
 b=y30KVxzyswsCeTvSsEfHSYSq0ULhBTKdbsq82oqr3Jf9/XuOieB1viwT59Gh32olvy9U3SA4G
 zHatl1LNqI6BgyY6R2PQHn9oQ2+ACsoHtTqmPULknrn3XBG4TNUsPho
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

When pm_runtime_get_if_in_use() returns an error other than -EAGAIN,
such as -EINVAL when runtime PM is disabled, the control is still
written to the sensor and the usage count is then dropped without having
been taken.

Return the error instead.

Fixes: 04fc06f6dc15 ("media: hi846: fix usage of pm_runtime_get_if_in_use()")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/media/i2c/hi846.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/hi846.c b/drivers/media/i2c/hi846.c
index 7ca899c80bfc..e11891ba3e98 100644
--- a/drivers/media/i2c/hi846.c
+++ b/drivers/media/i2c/hi846.c
@@ -1354,8 +1354,9 @@ static int hi846_set_ctrl(struct v4l2_ctrl *ctrl)
 	}
 
 	ret = pm_runtime_get_if_in_use(&client->dev);
-	if (!ret || ret == -EAGAIN)
-		return 0;
+	if (ret <= 0)
+		return ret == -EAGAIN ? 0 : ret;
+	ret = 0;
 
 	switch (ctrl->id) {
 	case V4L2_CID_ANALOGUE_GAIN:

-- 
2.56.1


