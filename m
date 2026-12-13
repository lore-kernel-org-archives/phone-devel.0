Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201326;
	b=vtxqxjyfsASI5vyYViEmX/t94DqT4RHjI7BEx21CuKM0wg9QnlKbV1pZHX/hCJkoycFk
	 fQsS9+xMVUGdGmUcaXcbNAfCh3+0Ifb9itpGi2ixjC4nG5vCjzs801xAsIHDBgTs1g+Cn
	 7CtqE8PYKfYjYDM7E0kUg3yICfFHGR6cB0sgamiunx3ma3BrMDO/wo1v4yGI/Bmkx9Bld
	 sUE6RwaX+5FWEkGoim39jz+HSwjnFmpYNSxyBfYSfGbJEVDfDpGpGh0CuYaowcMzdZsL1
	 9+L5s97hhg/1mZwjvQs0gR8hM0xlj7lp18yk7MLXlV4BU2FwrVweLtCmyhueOq8R81w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201326;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=WEQhilqnGXnhgaYmA7ujqC/8zjZXd+rcYzu7CNOaaI0=;
	b=f25AaqIU2yjzDpgEZH4wJ2Wf9m8kb0MOiAF9gfpHK0haoVTjr7VreuCso4hm38Rqxk28
	 3rKf1PUc5cd3Ya73EdZ4UxhRCQ/tBRtXRRydtNo5VrzNuDZ1IRMhgjytpcXBVd+U0OHeU
	 AiOHEBsOLAhJ6JyyRcab9XfDH2b7wWl/XPecEzBGLR2PYf1YtzNpxJzfHTDnwqmu9H48C
	 pbqrmT1F4pDdT1NhNiCeLF4uQm8mnEtSlNwns3cbBGm5xuPny9xmy4vOuhxqJwLhV3ITi
	 ARuB3qhAs/YQ3eiS66H5YyZtkOfebrhvyXi9PI3oSlTUybceNKOMy+mWJWCn2cPz2fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b="oVgk5/e/";
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58FC7606A31D
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 22:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58FC7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=oVgk5/e/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=WEQhilqnGXnhgaYmA7ujqC/8zjZXd+rcYzu7CNOaaI0=; b=oVgk5/e/rq/tdnOz/k17T+oAUB
	XiZhwUEVEoUJus4JUnYGROodZyssAmzFyJpkn+hbrFdeUS5eLn0GxAwU2bC53flsZCWLCN5A6c0vc
	cI2OZP9jACvt0xtPA5DRBzOs9Md2Ue4xqPHhQmWdKZmL0I+vZSrcrEYrDVpvets4AG/E=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xcs9u-00000003Mm6-25GY;
	Mon, 14 Dec 2026 01:35:11 +0300
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
Date: Mon, 14 Dec 2026 00:46:03 +0300
Subject: [PATCH] drm/panel: novatek-nt36672a: Make use of
 prepare_prev_first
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-nt36672a-prepare-prev-first-v1-1-4d9a19fa9608@minlexx.ru>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBCF4auUWTvQSWwUryIuYjqt4yKWmbQIp
 Xc3tavHx4N/BWMVNrg1KygvYvLJFXRqIL1iHhmlrwbXukCOPObiQ7i4iJPyFJX3XXAQtYKpT56
 67sxXaqEW6jXI91+/Pw7b/HxzKnsStu0H0cb4ZH8AAAA=
X-Change-ID: 20261213-nt36672a-prepare-prev-first-cdc31554e810
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <quic_abhinavk@quicinc.com>, 
 Douglas Anderson <dianders@chromium.org>
Cc: dri-devel@lists.freedesktop.org, phone-devel@vger.kernel.org, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>
X-Mailer: b4 0.16.0

The DSI link must be powered up to let panel driver to talk to the panel
during prepare() callback execution. Set the prepare_prev_first flag to
guarantee this. Errors without this patch look like:

 sending dcs data ff 22 failed: -22

Fixes: 9e15123eca79 ("drm/msm/dsi: Stop unconditionally powering up DSI hosts at modeset")
Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
---
Somehow this patch was forgotten during the last panel-nt36672a
rework. But during recent testing on top of linux-next errors
were reported, and we've found that this patch necessary to avoid
DSI transfer errors during panel probe / power on.

With it everything works: several screen off/on cycles went
through with no DSI errors.
---
 drivers/gpu/drm/panel/panel-novatek-nt36672a.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c b/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
index a5c1b1b8113b..0c2faa30e2d0 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
@@ -912,6 +912,8 @@ static int nt36672a_panel_add(struct nt36672a_panel *pinfo)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get backlight\n");
 
+	pinfo->base.prepare_prev_first = true;
+
 	return devm_drm_panel_add(dev, &pinfo->base);
 }
 

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-nt36672a-prepare-prev-first-cdc31554e810

Best regards,
--  
Alexey Minnekhanov <alexeymin@minlexx.ru>

