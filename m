Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252615;
	b=I+o3LW9pAE0ohxB5UQAXCBhz0R/Eri0YNlSNUW7O/JjoAiNByq9QCJWf7WO7H7uLrEA8
	 wGQBT++l0vb2vRQTen3X+SMu1x+3iQV3/lfjIm7smEriPeN8CoL/ZeLv7PowuspFMdEv9
	 o2+ARf2BIKRSe5oznGZGD/ex+AD0t0/ZEiIpTRDxRv71tfs+Lu9TC1ooFrFrZX3+XC81q
	 9iITjm40HNF9IZsfWl9f8c+b8xEXfqTtUDgc3jUl/hMzeB2ekQa8hh2ymO8eIMz4pNMxw
	 5/jS/hI7CRJ17PHekB2WYa2aVps5lxGD1ffhx35ngqzc9WkELiSpqyulcY1zjmkHTsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OAV/cajHwcCM34gsjLtoevJ9IzPm5WQZ83GjL8TDOnE=;
	b=oxb73gMFdiXKHJ+zYBNP6d/0QZCjUJ5ujZAeb8o53Dc0bc0UVdQtgwPHBoGNzL1wj0/Z
	 mdkrHWqw8qVdoRpUI4CuBB19P3OGwNgXYTyLcne0baogqlPC4t4g5n99eCk8IrD3iQ0Bb
	 nOKzqbwhsc6tw/aB7KyT/iyX8bG7kfmI76gE+PHB+0c7nIL4PrgVjb07mc9vFOTKwaDky
	 P7VPAELendPSGzvn51LA575hxTq0YA0YZ3ExZm6Hd8+CDESDldtfWP47AfXiqdVrIG8Kn
	 3+t8ikj1095iqv6Iz9iEEBJAs3mFQg+xcPbbUUf6Sfg7uiNxVJavauiUL3GzY6U0qcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3pDFqyL;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0850E606A32F
	for <phone-devel@vger.kernel.org>; Wed,  2 Dec 2026 23:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0850E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3pDFqyL
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso65830f8f.2
        for <phone-devel@vger.kernel.org>; Wed, 02 Dec 2026 15:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252613; x=1796857413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OAV/cajHwcCM34gsjLtoevJ9IzPm5WQZ83GjL8TDOnE=;
        b=y3pDFqyLWFjHVrK6mcthXGXBC5WpIgVZxLVlF/fSKtPhzLi5IUriNpGQuBip6wbNca
         cUjVG1WMOK9qbX2udGLzNyAoY9lIWIzHfLhrRS87xaDUDNnzu0wlYDngNjzNpwdMfCSm
         dxpqOZwA5wDEtjz/cT8bYXV3kifnb6IEwvAXTlQO0JpXfi2h05bhuA8qpN1xxASTTzku
         jFF5lKMpFrTplZKWjFG31joB/xRxLDgStXfO7gCNlL4Mkw6DjIQfe2IWIUm1D/F2o/XZ
         t2YQ6KpJfrnHBur11XzzIvQ5q7WJ9IAeRGE6Ot7XU5gngoXXkcSDiaHy29x6NlyXm6I3
         yT2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252613; x=1796857413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OAV/cajHwcCM34gsjLtoevJ9IzPm5WQZ83GjL8TDOnE=;
        b=zKIem3jjqEyxIEcznYSgaZlrex7ThAn78t3BPf7qmEyxl98yyIgQFwLpB8jX572n2o
         lWRc3Nkj0IR6HmesIEZbX1n+8EXciNg4QDP66qLnZOhWsmD7GD8jLvVzDfNIOZBNMVMi
         GBk5FGh7vBqCJf+rnhqNUdieWaCbgsRKnuXRVW0d9LvCmIzH7uW8UDHd9nFyr0OdGpH1
         d+TsCHLrkG9fZpP7nYNwF7xfHfHi4VxESX3UJ9QCcHb6fqwlhcQojk++5YXzRtlgdyWZ
         X96nfHE9P9SLqsKmrn+pZDn43zg0mgOz3MVPNV+xauvQswbimQJPYi+NqhtlEesw82GN
         3g9g==
X-Forwarded-Encrypted: i=1; AL+hErHdW/ltTaakN4+tfzfCJEvTceqB6KfmTa5Q9HEQuF8z7E1I37frnyCavQp1pXjSB1VnWqZrfAR/WeEQ0w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9nGAvkdY+d6kS+gIzkXcASOlFnYLQ6rWe2elBLuRVsnLqvCMX4
	9WQN7O9dsdiOhX49gX2PY7L6um+Bu+2ZsjX2Rkos28XdAEBkkPTvisrk
X-Gm-Gg: AZFdTZcfVYopv58Z4g6e0boKW7m3ZuwEJ8AUrYTfh1H3EacRYViYW5dDcKB7Myj1mBd
	FU65sm7IqbZSTzeL5+k5oxn89w2HgeWC/7zRJugW6Yw1W6zZWZo/YE68llBBSJm5+WEW0IUNbeY
	lKvHf8jJYJTZiz2eorpD0XcEVmyqXQOmwtRc3AiG+WTE5AGq6oT0mm0iAwLe3IV893wo1vd/OoG
	I5YWrvpPW9p11gpRYnpUWbPcTbzRodsn4n8xI3Qhbtk0wiiUIQluB4Nsd8c/oelOYtyZyxPpKjq
	wgRBSKHyKbuREvQg1kfvLPoRctpdaVk+czEHOtM/b8Z+pDZVkCDS7AWEhLTEDKjT6g5KyVXz9UZ
	xcVQDfyf8avh3dxgmo9pJIc+y9/U0Y8ih2qEXpwDIO0zaCp49ihHwHYld3Fp+HXzoHL8gu8GZJN
	GQJjebuN3EN6s5VmcQGXCGIqffGvLhFmZad8hTiJ+U2do4s+UCJwVt/cXDEStVtuGHsHi9TlyFz
	oUApXkNg341LyiV3xl+BiMH16sMy+XUoUrrUPnZbi4LEGtbOTcpWHB2dT4Y9PgB+hjupvxF8oxO
	gq/qeLfZ2bZP2gZH+dMprVEU3bVWo90laq98U6AS
X-Received: by 2002:a5d:64c9:0:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4aec8ff24c1mr71678840f8f.49.1796252613418;
        Wed, 02 Dec 2026 15:03:33 -0800 (PST)
Received: from unknown.m0rf30.ray ([2a02:b021:8011:256b:d13a:b0f2:c168:28e9])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm81180838f8f.2.2026.12.02.15.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:03:32 -0800 (PST)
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
Subject: [PATCH v2 4/5] media: ccs: Make the source pad format follow the crop rectangle
Date: Thu,  3 Dec 2026 00:03:01 +0100
Message-ID: <0f9570f5b67395eb24bac5cb8958a21ed4ceb482.1796251498.git.morf3089@gmail.com>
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

The size of the format on the source pad of the pixel array, and on the
source pad of the sub-device that is the source of the CSI-2 bus, is that
of the crop rectangle on the same pad: the analogue crop of the pixel
array and the digital crop at the end of the pipeline, respectively. The
format was only initialised from the pixel array size or the compose
rectangle and never updated when the crop was set, so after setting such a
crop the format did not match what the sensor outputs.

As the format of a source pad can not be set from user space, and the
format of the sink pad it is linked to has to match it, link validation
fails with -EPIPE for any crop other than the full area.

Update the size of the format when the crop is set. As the size of the
pixel array format is then no longer its native size, use the native size
as the bounds for its crop.

Fixes: d8bca3ed1d70 ("media: ccs: Use sub-device active state")
Cc: stable@vger.kernel.org
Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
---
 drivers/media/i2c/ccs/ccs-core.c | 31 +++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/media/i2c/ccs/ccs-core.c b/drivers/media/i2c/ccs/ccs-core.c
index a4af27de5..acea07d90 100644
--- a/drivers/media/i2c/ccs/ccs-core.c
+++ b/drivers/media/i2c/ccs/ccs-core.c
@@ -2541,6 +2541,14 @@ static int ccs_sel_supported(struct v4l2_subdev *subdev,
 	}
 }
 
+static void ccs_get_native_size(struct ccs_subdev *ssd, struct v4l2_rect *r)
+{
+	r->top = 0;
+	r->left = 0;
+	r->width = CCS_LIM(ssd->sensor, X_ADDR_MAX) + 1;
+	r->height = CCS_LIM(ssd->sensor, Y_ADDR_MAX) + 1;
+}
+
 static int ccs_set_crop(struct v4l2_subdev *subdev,
 			const struct v4l2_subdev_client_info *ci,
 			struct v4l2_subdev_state *sd_state,
@@ -2556,7 +2564,9 @@ static int ccs_set_crop(struct v4l2_subdev *subdev,
 	comp = v4l2_subdev_state_get_compose(sd_state, ssd->sink_pad,
 					     CCS_STREAM_PIXEL);
 
-	if (sel->pad == ssd->sink_pad) {
+	if (ssd == sensor->pixel_array) {
+		ccs_get_native_size(ssd, &src_size);
+	} else if (sel->pad == ssd->sink_pad) {
 		struct v4l2_mbus_framefmt *mfmt =
 			v4l2_subdev_state_get_format(sd_state, sel->pad);
 
@@ -2579,20 +2589,21 @@ static int ccs_set_crop(struct v4l2_subdev *subdev,
 
 	*crop = sel->r;
 
-	if (ssd != sensor->pixel_array && sel->pad == CCS_PAD_SINK)
+	if (sel->pad == ssd->source_pad) {
+		struct v4l2_mbus_framefmt *fmt =
+			v4l2_subdev_state_get_format(sd_state, sel->pad,
+						     CCS_STREAM_PIXEL);
+
+		/* The size of the source pad format is that of the crop. */
+		fmt->width = crop->width;
+		fmt->height = crop->height;
+	} else {
 		ccs_propagate(subdev, sd_state, V4L2_SEL_TGT_CROP);
+	}
 
 	return 0;
 }
 
-static void ccs_get_native_size(struct ccs_subdev *ssd, struct v4l2_rect *r)
-{
-	r->top = 0;
-	r->left = 0;
-	r->width = CCS_LIM(ssd->sensor, X_ADDR_MAX) + 1;
-	r->height = CCS_LIM(ssd->sensor, Y_ADDR_MAX) + 1;
-}
-
 static int ccs_get_selection(struct v4l2_subdev *subdev,
 			     const struct v4l2_subdev_client_info *ci,
 			     struct v4l2_subdev_state *sd_state,
-- 
2.56.1

