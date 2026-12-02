Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252614;
	b=Zt/8Oc6HQv843M2cjAjObxz9nGKRHFJ8dyPa85f4qQQ1Dz3pq5oWFV2/lae+gad07RyR
	 yQNIYcpRxQ3wz9IV6477WSs2jNEl6WTnVauaT8pbWJbLVgfqCTVjPWOnOGU1kwELyOP5k
	 V+1POsbgvAAa/IARRmeDcS58vjET1MpiJs0S8zNlD3rjylMjAjkcy39BOus+dcnK2VND6
	 3WA7GDl06xq5TTY6C79+xDnGmmGZldIKpve90Hdq48HyHqDobvWM7PZheSxxKG+knQ4+t
	 maDHRynWoK63zVklKkiMHd7i4nIRurnSCd6o+7ls4gYdr33VQdVUUfZVZnV4TdbadCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lQIXKgfw5Tc861Yh3ggEBqvCfz597aQMM2frFNhzB0o=;
	b=LnydZ0DMn7Y6aecoHWmrIAVaAEtIF9KgyLPjsguegGtJnNmBFxenxwDJ9kYWtXYPqydP
	 rJe6FJ7p/yuEN9X8PfUWdKXU6p5UC3/kQCFARkVDrHDxb/aFDSsfduPkhPyQ+gD4eSoJ5
	 a+PD9U2Ro8UXCrXpdl/3uiOfbnfw2EN9Ln5B3HO68IEk2U/f/H5jcgz6uUJgKHh8qmCGt
	 eEanSW51AbvUA6iuX1IORVQD0YLKcwPrpDMvZVnvmsKPI1VUQsdu+XyApHCPEM7OXFOEQ
	 Iujc91oTh/GQpYPtLGyyp6JBI9NBjS/ryqVNc99SbqoFySzUqK9dfJ0/wN9ftgC6pyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JidamSwU;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B37606A6A0
	for <phone-devel@vger.kernel.org>; Wed,  2 Dec 2026 23:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96B37606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JidamSwU
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so12615946f8f.0
        for <phone-devel@vger.kernel.org>; Wed, 02 Dec 2026 15:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252612; x=1796857412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQIXKgfw5Tc861Yh3ggEBqvCfz597aQMM2frFNhzB0o=;
        b=JidamSwUw772kmTr10ZjW9ksikTNlLW/mka9GINWlPL2+Y1t5tjojtFCh810lUsrBm
         yvC/nJfWn3rNlg9JRWiJmZ6/sI8MoV0gJqa06nPaTPCKjyaj6rGrhtbt/o8QoXwpZqav
         zCIdhLQWmEM9/clc9Oyc0svB4OpdrA0hdUrW2pQDuPCK/rUbkUByrgW0n0/mvbqs0KmJ
         fr/y04Xuf6tyhkfBT7XgSxVpRTENMGS5rD/ri8B4SiOhtYiwXGjBp206BSY/hCU3YI5c
         5SyX1F7cN8ZF2548DOe2zyhc3SaiAr1+N1ePronRXCGEHjOpa7+N/FSwMFDN2UEVzkvR
         6skg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252612; x=1796857412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lQIXKgfw5Tc861Yh3ggEBqvCfz597aQMM2frFNhzB0o=;
        b=X8iHLILZ37Ytmt415Ds45DkxQSHwG/ZcO0FcJt7ISzAGr9WSnDad/fy0bO/Yka33xU
         8sfMAA1Pfz9vge61h1POf14ImN53uu/WrscWpJQvYg9Dj7pQIyB0+9umH+lkMX1fizP+
         EZZKCEvzFoaOM2F1KZBBoPiODNrL8l3s0Yw5rh+VfJGsSZM2nsQR1RqyImkD33Xk/XCc
         0NFdRKzS6sY/qqi4+dFSBzgWnTIB4QXBF+pk/ToB9LXMKUKai7uHF9X3M3F5pQWkyaIk
         ZF5YyROULmnJGc90ihL8WtSENH2Orr8ADTVnqnATEcm6q+0Xx8K2nnVgi16TtbNtxbV/
         1+oQ==
X-Forwarded-Encrypted: i=1; AL+hErHcg+M7Hqw7HictFmXkprVP6t3P05y8B9jwp13q3LISrayMLhj2Y+fiDAivQTJp+LBQMhwR+45nqixX6A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9LP5DamxEal1sODao2kY1ryMdWhQxqjxgU6tUFgXYmpoRbTIno
	jHVLcJaoO5oEkhEJu8x8Eb1ycsgo0x9kVlQtEkaKqIsQRGFNA8B3fext
X-Gm-Gg: AZFdTZfFRnkmbWXGy10n7+0IsVHUa0UuxDYJXk5aD2B6AIMRjYmX08NOXc69eVHFd5v
	9hBZsIB2aBuBRbVE7U++yd07GK6z4/9J87zT5T85Z0qVg4lz2qBXzFeDA/QIKEwtQjYOCJpgUjW
	MN/t486uiZZSc1fIRKO+jqVnl9YrOR1cTgE+EILuKMD5vWxl67jc2VJmY2ax/krF+5BaPyfAlrQ
	qmNuY4dCk/yOggHUpABNVqqj2JnDOb/28sEyalI7COP1cNZ6uKqQedBzUNMMLEzHf/4rr/wpIK6
	czdj/e7u/b3YpjbqFK4r7wTpIQBw03AOV92q8K17zljDBL2Gp0mwRKXUrgWkde75KH+by7mSaZK
	f1NpCXl05Ik6qP4RrzKazgFAEWYYr+Q0zp4PTOUdsiUsTv050T7JjOymGBZBLJNJKMAN82kRCwU
	QnqnzBy8rNsDtoh6S9TwsrpFourTYpS9myWn7t8NBwfgiCoZLNWWKWwFRGI5XS0PBQ2Gbivm4fH
	VQ3uCz2V0ArE+B2yKY25JYBrw2xcXCnciqhspfjU4SSfIb66AAjHD1ygSYfaU8L4Jrba9K8Ud7l
	pKJXhcIbV2Pt6VvchcqkS3yvrk3CLwsvEsEFPvOn2lwVP6ycHxK9EOy2qacBQA==
X-Received: by 2002:adf:ee47:0:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4abb514608bmr63497820f8f.23.1796252611894;
        Wed, 02 Dec 2026 15:03:31 -0800 (PST)
Received: from unknown.m0rf30.ray ([2a02:b021:8011:256b:d13a:b0f2:c168:28e9])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm81180838f8f.2.2026.12.02.15.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:03:31 -0800 (PST)
From: Gianluca Boiano <morf3089@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	David Heidelberg <david@ixit.cz>,
	stable@vger.kernel.org,
	Gianluca Boiano <morf3089@gmail.com>
Subject: [PATCH v2 3/5] media: ccs: Store the format set on a sink pad
Date: Thu,  3 Dec 2026 00:03:00 +0100
Message-ID: <affa20f865cd641d8fb38a72762594360f487ab3.1796251498.git.morf3089@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796251498.git.morf3089@gmail.com>
References: <cover.1796251498.git.morf3089@gmail.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Setting the format on the sink pad of the binner or the scaler only
updated the crop and compose rectangles of the sub-device and its source
pad, the format itself was never stored in the sub-device state. Reading
the format back returned the one set up by ccs_init_state(), i.e. the
size of the pixel array, and the selection rectangles, which depend on
the size of the sink pad format, were bounded by it.

Link validation then fails with -EPIPE for any readout mode that does not
output the full pixel array: the scaler's sink pad format is the pixel
array size whereas the binner's source pad format is the binned size, and
there is no way to make the two match from user space since setting the
sink format has no effect.

Before the sub-device active state was used, the active sink format was
stored in struct ccs_subdev (sink_fmt) in ccs_set_format(). The switch to
the sub-device state dropped storing it. Store it in the state again.

Fixes: d8bca3ed1d70 ("media: ccs: Use sub-device active state")
Cc: stable@vger.kernel.org
Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
---
 drivers/media/i2c/ccs/ccs-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/i2c/ccs/ccs-core.c b/drivers/media/i2c/ccs/ccs-core.c
index 1cc435085..a4af27de5 100644
--- a/drivers/media/i2c/ccs/ccs-core.c
+++ b/drivers/media/i2c/ccs/ccs-core.c
@@ -2275,6 +2275,9 @@ static int ccs_set_format(struct v4l2_subdev *subdev,
 		      CCS_LIM(sensor, MIN_Y_OUTPUT_SIZE),
 		      CCS_LIM(sensor, MAX_Y_OUTPUT_SIZE));
 
+	*v4l2_subdev_state_get_format(sd_state, ssd->sink_pad,
+				      CCS_STREAM_PIXEL) = fmt->format;
+
 	crop = v4l2_subdev_state_get_crop(sd_state, ssd->sink_pad,
 					  CCS_STREAM_PIXEL);
 
-- 
2.56.1

