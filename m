Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150796;
	b=4ilKPo8PAGVvn7vKcw/k4eHUaY0Qs1qSHoXQhCJY9U8ZeiIVf4aab/8K09oLmgIjJOwP
	 zGEFahTZCILSfSG4n9TqdHl3Cbu0HSWywb72w9GPMv8y0dx4Di8wB7BrLPnmFkzlJ6QaS
	 fieJL6OrH2OW93+0IZe5wjUfYzbUu6GA5QJZ3bpzfw/oFQenVNZgGlbVaTSpwl0xp3I2z
	 8gSwnKqI2XdSizUmb5PeN7Vt2jtSqeCgYi6UiGhr4eulRFUBLhFB0JcXZcRGC/btvqPIL
	 cgPg5CBNi7MGPJ4jG+qWRFqGyavzWCwMxnxdPagZ6eJNRi3nEVmTMC3YUqrevafnIDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150796;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cMiRGwfOKj+XZYfBz5JRy3TxgG+JSCRYEmid7LPJnXI=;
	b=z9N+7qE0YtkPcFr3nOIfS2AfOHMb/2uLjP+nDVsSwz95O/u1fplouOB0LiBdHVPeDUOM
	 oi/EhQxfdcFtSVhHGDThkgquhiRRdkwpsDV/o3j2VbdiCtm6I7bRUM47NWdkBjauwmAyf
	 +gjcZcQ716Q/xjoFtmPH/7VR6N+zNMhSM8SBxXSNxQO6mVLN8O6NQjvYcNpltXqNhQsW0
	 6kudegfKUfld0NS8TW2DYVHVswNyAvHkwMPwTnCe5Sy2j2ge4xokvWDse2S8WOi43h0T9
	 s4ih5EJ5VjUd/xAcTOLC5/uba2BaXflt3/KlybFEPSepqiSHxo35V78LOpaC1l9I+PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdK1wEJ0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB1260A260A;
	Sun, 13 Dec 2026 08:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdK1wEJ0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150795;
	b=TRKQqDavHcmmntB6dyke1rU2BtW+QtoGEbpBMfJ7f5nYa8wYXKFkKZGLQz3kwevasP85
	 HqYOLZCYu5VG/Yi4LCK5ES/2h5YoMV4HgFYxcUfe76NyboY6VC9/tP+qCq3fJLTVXGQra
	 ra6SrF/V1aClud7xMeCPRJGI6/zXgaRodUGnOPzUayHA8YsZDOU3CZmzDdx2MLBBIDmRZ
	 CHQ1Mo24ajqF+4V0xS13qkUvhxUEIVO2YQOUv1f7bEhwsRsD6iOaWl1RXL0PA9mUTrDDl
	 1iDKDtxxow+JfnGKXYN5xzP3LBu36Byo+Ui15b+xExRJ8k3CDlhdIbY/4AGKg9ddX4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150795;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cMiRGwfOKj+XZYfBz5JRy3TxgG+JSCRYEmid7LPJnXI=;
	b=XYUnrTDluuE8yU+GAkKzMZw80Vv28ti91kU5/L/Ub5UxhH0KjLaA+wl0sXuTON9vWKO1
	 2OZaIRuyVm0haINA1t8hlMTTqTVAIYYGCP0waEz2s8rX6OYsuTO2Sc9Qh7MnMvzahkne0
	 daG0OsWUoOHri61rBxE3fM69elAbDVotZjrnhWLMizVoTnLHs3eJtYS2jsVVAAs0OMSio
	 eVH9XnUJeGPNjH4CK1U4WiWc32vqVbAIohthlfJjBtR7sx2HQlyvOI6PnWxgQwdLBanir
	 YmNaPEOX597wDm3NcKarXZBiSlCbqye2rz2sBhkK4r552Joa7xm0OyrTylDLJqw5QsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4AB0A1F01825;
	Sun, 13 Dec 2026 08:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150795;
	bh=cMiRGwfOKj+XZYfBz5JRy3TxgG+JSCRYEmid7LPJnXI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gdK1wEJ0KQypDRJGnglQMuuh7shc0qVb6JbmCiCq6WI+2KLqK22FaC7beOFiy+Md7
	 8fjpO0S57XKUqifR0Jv483R8F9HZOwgrqUDTPuZIlSXBBsbKmR+AcqqDLHUm7Cfgcw
	 AcMKBK5tb5m3irggcp6i6dTdHxlHhLvDlLerGUKP2ke5P8037SjslWWQZUk93wrRyt
	 Xjp4iEH/3IHhUTgNDmWpIOt0McaCoKKb+h3UT8LjpzDRNxvuUxlzJ/y/DfUjMQ18Uk
	 Y8JrK19AmUEyaU2+9yievWzBQZGPQsH2+y2dx4cyhpWQjRE+O0I06XNnldNT8Jgpl5
	 +0ma4BhFdwHCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CB2C5532A8;
	Sun, 13 Dec 2026 08:33:10 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:11 +0530
Subject: [PATCH 2/2] media: mediatek: vcodec: Fix the first job after the
 H.264 header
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
Message-Id: <20261213-aries-vcodec-fixes-v1-2-912e71c0e397@yahoo.com>
References: <20261213-aries-vcodec-fixes-v1-0-912e71c0e397@yahoo.com>
In-Reply-To: <20261213-aries-vcodec-fixes-v1-0-912e71c0e397@yahoo.com>
To: Tiffany Lin <tiffany.lin@mediatek.com>, 
 Andrew-CT Chen <andrew-ct.chen@mediatek.com>, 
 Yunfei Dong <yunfei.dong@mediatek.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Alexandre Courbot <acourbot@chromium.org>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150789; l=1542;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=6/dEoFfXkIkgPfSg3eax0VAM6UuYZ79lyu8cB21kIeY=;
 b=Hrt/hCD4kmlmVxaVBI5qYG0rq61PTILoqul57GkSvHXzIApLKs3qqGUS1xW/zByUT7goOyWCZ
 VGRLUJdWMqbBFovRyBSB59hJd3XeuQkhtZm2/Ep1F68b2EAJoPMbVDx
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

When the H.264 header is encoded at the start of the first job, the job
is queued without applying the parameter changes of its source buffer,
and it is queued even when encoding the header failed.

Finish the job when the header fails, and otherwise continue with the
parameter changes as for the other jobs.

Fixes: 4e855a6efa54 ("[media] vcodec: mediatek: Add Mediatek V4L2 Video Encoder Driver")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc.c b/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc.c
index f7e3fbe875d5..52ffd5a85f55 100644
--- a/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc.c
+++ b/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc.c
@@ -1200,11 +1200,9 @@ static void m2mops_venc_device_run(void *priv)
 {
 	struct mtk_vcodec_enc_ctx *ctx = priv;
 
-	if ((ctx->q_data[MTK_Q_DATA_DST].fmt->fourcc == V4L2_PIX_FMT_H264) &&
-	    (ctx->state != MTK_STATE_HEADER)) {
-		/* encode h264 sps/pps header */
-		mtk_venc_encode_header(ctx);
-		queue_work(ctx->dev->encode_workqueue, &ctx->encode_work);
+	if (ctx->q_data[MTK_Q_DATA_DST].fmt->fourcc == V4L2_PIX_FMT_H264 &&
+	    ctx->state != MTK_STATE_HEADER && mtk_venc_encode_header(ctx)) {
+		v4l2_m2m_job_finish(ctx->dev->m2m_dev_enc, ctx->m2m_ctx);
 		return;
 	}
 

-- 
2.56.1


