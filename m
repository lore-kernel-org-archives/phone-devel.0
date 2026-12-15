Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376288;
	b=QAQWbAHVCWnCYgw7XUUp9DoGlbTWsGDZMNzE9irF6DVBTzuG3DHt5hsQBvuJ8JZ6sNf8
	 51UoNxDqeGYaF00W3GiLTP/gT04AlKssobRG7UE+26Q+3Ce/v7dKvNZDpmjqHl41hGp95
	 Kod0uzwvDcOMcBgGuU/QBSMV0AwxVJ5ROoIgStfJrf7al1uCkqUg0EXfl5UYLqgjsWsFU
	 RyrzFTPpO/ieU9g6hc9BMu/ZmIvlg0tRygpjFD4q/lp00shnpULjaOWYmzEAAH0uu29W/
	 DEqh+0UGj1zZXzo45nkyr7h2zGOwheoPy/1gaszB2KLXxYICeJmFkaGPUJHDVqBK9Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bK81yWafd7Jrmcb0azsU/Z7QsZmXxnykWojOfn8WVEA=;
	b=PZXgC0ZUMu6r/Cn+NtXqjpKQPWM7ngZwzD2CtGEc6IuuZj5HSP5VyEdlFP7Vax5pyYAx
	 ChNIbM5epneioKRQyTrmIaJN25I4zCvcI0nRBZ0Ug5UE3zfOSSEYPOi+BVVSVL+n+nR+t
	 wWigHENE+x+ags/MuLQK+4AaVqNrTPAlOV6bCKtkFEedBYydYk/bMS/rX5Y1E5BrA6Q05
	 5Bv+tOF0B4eZ7ze9TncqzM4y2wBbOuLyKd+13VBb2hguELIrBZGEEQsiVoSV6Rdzw/Av2
	 5o7KXvFv3WFFaU0Lz5mOSEhL+6+jW55pwRAZp2P8qWdi29YtrWDcbMZsJlr5LczOi8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Vr1oBM/b";
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63174606A321
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 23:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63174606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vr1oBM/b
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso13337921fa.1
        for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 15:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797376287; x=1797981087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bK81yWafd7Jrmcb0azsU/Z7QsZmXxnykWojOfn8WVEA=;
        b=Vr1oBM/bxbSTZlp2tHaLKIpZQjGCmw1wjpLPfax87GJaiwMCJSwZs3pSkdntFDeuVe
         VKLEu77L/VtGY6MuE4Is+DaXDKfE8XUdb0u1Xw0t0Q0tiADx43CmYJAntesjjGgd52Sj
         EsAf2AWKKG01V9/kbY0TUvnAe6i9Sll+mIft1+zZx0wVgCsmMEyhut+RO8wzut0QjuiW
         ErptLiIe2N3ALpZ3oMdVv59EUlef0dR9m0CItMPCopRUJCdyQD2pRZcd9842qxywXjsf
         UbyXZJNGbVeg3SrKj/NAwqrQxZAJ+38J9q1jYIQ3sR0QF+nWKYDKJGvwPfpplJDBFrMS
         uhUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376287; x=1797981087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bK81yWafd7Jrmcb0azsU/Z7QsZmXxnykWojOfn8WVEA=;
        b=zLY1gDfzDpq3sgxh8a58dhh36GA4rtrZlkVBlPZw6Et1RiwJlbRBs+zxnCC4/q2AwP
         zYtNGOX+kHSL6okAed3rcpMURR3MrZFT6Q4gVXv17xJJTE4FeLLt8IsGVGK4Dw8ewIEn
         YIULI/cvhdwPSsl8X57UlFR3GmqWazBaKlGjXdKJOaLBgaDdimPHH3EJnnFQuibSALus
         oY3Zt8b51P6pNws7ML8B0tE0iIRgyDow53KLrrvJLM0M+0doJI364Zec1opsyOke2UZx
         DPnSPvaLr91rchz8PJTWcRmOc2FMvXblNZglBPeDRAYXh0Gt9LbDEksBQtYjOIUlJytq
         3vAw==
X-Forwarded-Encrypted: i=1; AL+hErEInFh2btEbnlcL3+Y9eAO47aGEM/js4Soz8KOgeKl3QM2B6MTaC4+be3BbBlydkZZCoykgn857nkZ4Sw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6WpRRBkT29APqoJe0rZHLOkqpwgL5+U4rQ3zH+34Tvmjf+qY0
	CyhubvaNIZxsQIiTHKRb8RPmM1z0C9IaBU5c2KD8FPjtMkOjZ7AqYqzh
X-Gm-Gg: AZFdTZfC8zGSseJmkNQKNNRRg0DsTlF94bJQLPaT55UPRNsjec1D8lMx231vgb53ghk
	wtwm3sar3EDPNLN9///GwPHrbmEdNj+xb+NzKcBifZEinL61uOUUVgR3SohmprUGicBrTPjPZdM
	6p4VhPGPC99mZJ59elZSMGXHGDvY6Hff9ZUjF489IIFllxKESbhg9o+/Ahkcl1xgnkrAayFByla
	7uWaOk2nWA8w+EFkYVarNiXej7xZWahMAS/0KwTDsNoRZpMRTxrcrroONS8I+bEd1n+LlAPa2A8
	dCxQDuu5vfOcM7Gl3St1y1c+j8qcsXFMa0VbgVHtUEtaox9KAiGYgfWIn5skQTuavuecvXCDEEG
	5YChXE+zBbMDYEcfnqfIbETLj5y1CFyneiw/lTVny92D6C49SbhjNiUI1vRqaUaKwsEjbCF/9U2
	82CFMc+wJ+JHZOSQUsEWcTfld7/rcEacVmc92xsxUH+fyDyuZbwvq5TsNQQ5I3BvrVZeoPp0lXZ
	h7cNvsiE8PWiI03Ib39K0NJwcO2I2MRf6thwNssNjyrtXHOtzPgnJl5ql7cAXZ90W2+galy+kLN
	eYxcqvyrTpG/ifwLPf+yR1x0k3+zEwbjmnJH5HkxGhKxVTZ3x/fB1lt5AWMih7/kaid7grunfvd
	ZN7fo6IgCP4EkMhVCG/HXp6kKL45WPzpY7HvrtUsUzfq+smWoRIlM5GIWBapvigwd/KPkwQMDdq
	RpKYe1AVLp/oLt+RzgcQ5iriaSnU2tZW4XPMt09IWhx7svvO1wsHqJ
X-Received: by 2002:a05:651c:b10:b0:3b0:40af:b701 with SMTP id 38308e7fff4ca-3ba052847demr873291fa.1.1797376286535;
        Tue, 15 Dec 2026 15:11:26 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dee80fc3sm1746431fa.30.2026.12.15.15.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:11:26 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: David Heidelberg <david@ixit.cz>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH v2 2/2] drm/panel: novatek-nt36672a: Add Tianma panel for Lenovo S5 Pro
Date: Wed, 16 Dec 2026 01:10:18 +0200
Message-ID: <20261215231018.168707-3-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215231018.168707-1-gabin278@gmail.com>
References: <20261215231018.168707-1-gabin278@gmail.com>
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

Add support for the Tianma TL062FVMC32-01, a 1080x2246 video mode panel
based on Novatek NT36672A, used in the Lenovo S5 Pro smartphone
(lenovo-sprout).

The init and power-off sequences and the timings come from the vendor
device tree (qcom,mdss_dsi_nt36672a_tianma_fhd_video). It looks like the
Poco F1 Tianma panel but uses different values, so it gets its own
sequence.

Add page switch helpers like the ones in panel-novatek-nt36672e.c and
use them in the new sequence. The sequences of the other panels are not
changed.

Reviewed-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
Changes in v2:
- Add page switch helpers and name the pages (David)
- Comment on the display on / exit sleep order
- Same commands as v1, kept Alexey's Reviewed-by

 .../gpu/drm/panel/panel-novatek-nt36672a.c    | 171 ++++++++++++++++++
 1 file changed, 171 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c b/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
index a5c1b1b8113b..2bdc5fb27371 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
@@ -28,6 +28,21 @@
 
 #include <video/mipi_display.h>
 
+#define NT36672A_DCS_SWITCH_PAGE	0xff
+
+/* Command set pages */
+#define NT36672A_PAGE_CMD1		0x10 /* User command set */
+#define NT36672A_PAGE_CMD2_P2		0x22 /* Image enhancement */
+#define NT36672A_PAGE_CMD2_P5		0x25
+
+#define nt36672a_switch_page(ctx, page) \
+	mipi_dsi_dcs_write_seq_multi(ctx, NT36672A_DCS_SWITCH_PAGE, (page))
+
+static void nt36672a_enable_reload_cmds(struct mipi_dsi_multi_context *ctx)
+{
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xfb, 0x01);
+}
+
 static const char * const nt36672a_regulator_names[] = {
 	"vddio",
 	"vddpos",
@@ -710,6 +725,128 @@ static void txd_x00td_deinit_cmds(struct mipi_dsi_multi_context *dsi_ctx)
 	mipi_dsi_msleep(dsi_ctx, 120);
 }
 
+static void tianma_sprout_init_cmds(struct mipi_dsi_multi_context *dsi_ctx)
+{
+	u8 reg;
+
+	nt36672a_switch_page(dsi_ctx, NT36672A_PAGE_CMD2_P2);
+	nt36672a_enable_reload_cmds(dsi_ctx);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x00, 0x40);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x01, 0x54);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x02, 0x5a);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x03, 0x60);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x04, 0x66);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x05, 0x6a);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x06, 0x6c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x07, 0x6c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x08, 0x68);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x09, 0x62);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0a, 0x5b);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0b, 0x53);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0c, 0x4d);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0d, 0x48);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0e, 0x44);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0f, 0x41);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x10, 0x40);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x11, 0x50);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x12, 0x60);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x13, 0x70);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x14, 0x58);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x15, 0x68);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x16, 0x78);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x17, 0x77);
+	for (reg = 0x18; reg <= 0x20; reg++)
+		mipi_dsi_dcs_write_var_seq_multi(dsi_ctx, reg, 0x40);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x21, 0x45);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x22, 0x49);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x23, 0x50);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x24, 0x55);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x25, 0x5b);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x26, 0x5e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x27, 0x5c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x28, 0x4e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x2d, 0x00);
+	for (reg = 0x2f; reg <= 0x3b; reg++)
+		mipi_dsi_dcs_write_var_seq_multi(dsi_ctx, reg, 0x40);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x3d, 0x40);
+	for (reg = 0x3f; reg <= 0x52; reg++)
+		mipi_dsi_dcs_write_var_seq_multi(dsi_ctx, reg, 0x40);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x53, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x54, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x55, 0xff);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x56, 0x77);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x58, 0x5d);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x59, 0x63);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5a, 0x5d);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5b, 0x56);
+	for (reg = 0x5c; reg <= 0x6e; reg++)
+		mipi_dsi_dcs_write_var_seq_multi(dsi_ctx, reg, 0x50);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x6f, 0x56);
+	for (reg = 0x70; reg <= 0x73; reg++)
+		mipi_dsi_dcs_write_var_seq_multi(dsi_ctx, reg, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x74, 0x06);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x75, 0x0c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x76, 0x03);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x77, 0x09);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x78, 0x0f);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x79, 0x68);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x7a, 0x88);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x7f, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x80, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x81, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x83, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb7, 0x76);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb8, 0x76);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb9, 0x05);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xba, 0x0d);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbb, 0x14);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbc, 0x0f);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbd, 0x18);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbe, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbf, 0x05);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc0, 0x0d);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc1, 0x14);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc2, 0x03);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc3, 0x07);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc4, 0x0a);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc5, 0xa0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc6, 0x55);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc7, 0xff);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc8, 0x39);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc9, 0x44);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xca, 0x12);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcd, 0x80);
+	for (reg = 0xe5; reg <= 0xf6; reg++)
+		mipi_dsi_dcs_write_var_seq_multi(dsi_ctx, reg, 0x40);
+
+	nt36672a_switch_page(dsi_ctx, NT36672A_PAGE_CMD1);
+	nt36672a_enable_reload_cmds(dsi_ctx);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_WRITE_POWER_SAVE, 0x81);
+
+	nt36672a_switch_page(dsi_ctx, NT36672A_PAGE_CMD2_P5);
+	nt36672a_enable_reload_cmds(dsi_ctx);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x18, 0x96);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x19, 0x0b);
+
+	nt36672a_switch_page(dsi_ctx, NT36672A_PAGE_CMD1);
+	nt36672a_enable_reload_cmds(dsi_ctx);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb0, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_SET_DISPLAY_BRIGHTNESS, 0xff);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_WRITE_CONTROL_DISPLAY, 0x24);
+	/* The vendor sequence turns the display on before exit sleep */
+	mipi_dsi_dcs_set_display_on_multi(dsi_ctx);
+	mipi_dsi_dcs_exit_sleep_mode_multi(dsi_ctx);
+	mipi_dsi_msleep(dsi_ctx, 70);
+}
+
+static void tianma_sprout_deinit_cmds(struct mipi_dsi_multi_context *dsi_ctx)
+{
+	mipi_dsi_dcs_set_display_off_multi(dsi_ctx);
+	mipi_dsi_msleep(dsi_ctx, 20);
+	mipi_dsi_dcs_enter_sleep_mode_multi(dsi_ctx);
+	mipi_dsi_msleep(dsi_ctx, 120);
+}
+
 static const struct drm_display_mode tianma_fhd_video_panel_default_mode = {
 	.clock		= 161331,
 
@@ -888,6 +1025,39 @@ static const struct nt36672a_panel_desc txd_x00td_panel_desc = {
 	.send_deinit_cmds = txd_x00td_deinit_cmds,
 };
 
+static const struct drm_display_mode tianma_sprout_mode = {
+	.clock		= (1080 + 133 + 20 + 22) * (2246 + 10 + 2 + 8) * 60 / 1000,
+
+	.hdisplay	= 1080,
+	.hsync_start	= 1080 + 133,
+	.hsync_end	= 1080 + 133 + 20,
+	.htotal		= 1080 + 133 + 20 + 22,
+
+	.vdisplay	= 2246,
+	.vsync_start	= 2246 + 10,
+	.vsync_end	= 2246 + 10 + 2,
+	.vtotal		= 2246 + 10 + 2 + 8,
+
+	.width_mm	= 68,
+	.height_mm	= 142,
+
+	.type = DRM_MODE_TYPE_DRIVER | DRM_MODE_TYPE_PREFERRED,
+};
+
+static const struct nt36672a_panel_desc tianma_sprout_panel_desc = {
+	.display_mode = &tianma_sprout_mode,
+
+	.width_mm = 68,
+	.height_mm = 142,
+
+	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
+		      MIPI_DSI_CLOCK_NON_CONTINUOUS | MIPI_DSI_MODE_LPM,
+	.format = MIPI_DSI_FMT_RGB888,
+	.lanes = 4,
+	.send_init_cmds = tianma_sprout_init_cmds,
+	.send_deinit_cmds = tianma_sprout_deinit_cmds,
+};
+
 static int nt36672a_panel_add(struct nt36672a_panel *pinfo)
 {
 	struct device *dev = &pinfo->link->dev;
@@ -947,6 +1117,7 @@ static const struct of_device_id panel_nt36672a_match[] = {
 	{ .compatible = "shenchao,fhdplus-video", .data = &shenchao_lavender_panel_desc },
 	{ .compatible = "tianma,fhd-video", .data = &tianma_fhd_video_panel_desc },
 	{ .compatible = "tianma,tl060fvxs16-00", .data = &tianma_jasmine_panel_desc },
+	{ .compatible = "tianma,tl062fvmc32-01", .data = &tianma_sprout_panel_desc },
 	{ .compatible = "tianma,tl063fvmc43-02", .data = &tianmaplus_e7t_tulip_panel_desc },
 	{ .compatible = "tianma,tl063fvmca01-00", .data = &tianma_lavender_panel_desc },
 	{ .compatible = "txdkj,txdi600yanpa-43v3", .data = &txd_x00td_panel_desc },
-- 
2.53.0

