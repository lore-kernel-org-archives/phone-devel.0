Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258849;
	b=DkldYWmDQSSTlfo/C21roVn07mbbqsINKq2WYtiGD0oxUZPW3eLquarQkvcyXEDmwLXY
	 26jO3Qhe6i3id6dIWsGYlPYuWyKleY2lJCpPiUuX39JSLgScY+bJPHwlH2duLpIhcyC12
	 /EwEE7QZROPnwl+F8Ux1/KYw0KPHiUyhUyLq8z50IUqS7c42h5DnLY9bNZsdk9dIJ6vTM
	 1HTh+2eJLKmYPFXVsd5trDAu0RS3fGLz6YuaYEWTjO+de17wnzkmSt9CaUNq1PF/56Z/w
	 D+DgGv8EsZSdbXK+FGUMqO332Pj87EVxQpYZzBQgWQjIOmi9wDD+3QdjY5Xq8lg4Arw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VKBpoqz7HotZ1G+/MpL7EJjO1hOzrNB09e/U7RnEh4k=;
	b=Xq+iNtQ+ozQLH+EJD8NaAQekM73GWgMRvy5zgH/+Q5RPNqmz1NRRWs1JPGNH5J3bihF7
	 pbVHhvZTTsYP+QM/6gy00FHYgQ0vq0mBAeHlyTtN2nItSKO0o06Jlqj/D1tTl43pRxGHb
	 7NduZEQ4iISb9Kn+C9fOWnPVBiIPrh+LEoDeJB5P7npXilI5ZsCkNwRpZQB2ohc7Mrnbk
	 GIc9owbPp+ZQb1/9olw+kz2HaB4eHJAPuyqj2leGcSRYWbd2ZBQUY9R9PMVXgQ8ZspHWr
	 q/188QXOtNaVnNsO7Ao8gX4GijMDQ0Q7bZX1ErN6YhX7HJpJUujxqDWcaCU7uclZcxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MifQ+5kw;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB86F606A33E
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 14:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB86F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MifQ+5kw
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso3960407e87.3
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 06:34:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258847; x=1797863647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VKBpoqz7HotZ1G+/MpL7EJjO1hOzrNB09e/U7RnEh4k=;
        b=MifQ+5kwZTot1ZAIkue0IccU77JSZoetBAyXwGR8YkX9UvT/xzYOX/gruDoGXDo5F4
         +ucCVPIETod85aoQc0seKP2vHeFjLp3dMF++ZYpdm65sK+fO9FD0FgbmRpPe4lJn4WaF
         Csu9rrCZehcsLF5CE9I+/3vhJULSzXeJKVfxBzcypG0VF6WUWoJ/t6eifAPyi6f+50GY
         NgMPjzenQnrTF5IAxjOfxnlyhGwtIf4J3/2YoU2d2MiVcAjXgaDfJZYayp4eMfBWUJ31
         HQZWyWhrx2bEXeEomiL9EvsQF6GFzt4ASPyz6pDa3YJWwgRh+nX+iJ2MOgZ5/tSyRyQY
         4OYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258847; x=1797863647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VKBpoqz7HotZ1G+/MpL7EJjO1hOzrNB09e/U7RnEh4k=;
        b=tRDS1nEWhUQkGtrnUMJcWK0D6uhjjd1FHLXJ0dpXgapwUIHnyuQ9b/Sj6/EX9InSMA
         E21qMi4KFP6QfEvTXbm6btE0uunIZ2NeC9xYMeHwXBYFVJ1UgOoYH533zPWjJFVMSha8
         elzeINVcIrnya+66ORNQJMz8av2T2ovu/+FHQ/N8kBHUX0YgENgwEGCzC4Xp8ycbBEMw
         tjXIyjLjrbj4cVNztml6NfeA+M6+tHH5ND7E03/3+Jt/R14QJ6rLOmzK8Jq0cgWHh3XH
         88D8NIDddFSlM9TQNafvhyv7Z1cvvGJheRe8fXhf9iNQao+SP37v9yP8+eJtNbvcibse
         +e8A==
X-Forwarded-Encrypted: i=1; AL+hErEMbKrjVfMLP0h0UHe0KOOK6/p864dlPStXw9ewvNUZIMbiXDtHOQv5wPT/Vh90eUnWCe14HoxxLXr+1A==@vger.kernel.org
X-Gm-Message-State: AB4q+uELuKBxg/8iGMNOWqbZn3RwwOmQxLiooHXPJDKlXbqc2rORtwRU
	CSY/bbgV52S86DW3LAXBcRR61NiFfYYWnzi8EjUKB2f9PbjU7/bud0rL
X-Gm-Gg: AZFdTZeclB3+QwcWq5ByZF6dtILQdFe5bL4zqV0Z3qoNYgpoXMA0JQg1jWwzUisdeL5
	Ztp65l/Pe0Z/LcKRcEnDXUBw8L+FhU0tvT0TXsGU55DgjvUq1+E0ryNNrR9VU3RdMKeoXyKc3ah
	vWJldZTFWO1iQvhk8CMyNet7uZ02vVKIjAIcttn0ny+A8Bd2NoI+9TimcHTQXwQ72usbjdnn4VM
	xu4Ls1iB1HwM3/C/VXAYZ/xHQKRAfjLNqdpCDtnCcsmfSPHaDUUbTcjJNmLY/fsi+jNOB8dAt6d
	hUMuECc8KWxboRKjTo+vGdN64+u/6X1Us9pMV4iiK6kQ4KEOwyMfwLy9lGsIql8ZftzOhFERPan
	82xkMvKfEuXy4hAAWGarOKJ1/Lj+OirYMbSdE/oVoPK0UDuLbpYaaK7ehBafnPYGaohr6av2kLD
	nNf22PyZ10vbNmK9NAG9pAM291InEUV2ZnIyedw5jcqyDw3DBZAZLCA99Nrq4z17vEeJU5TWOZc
	4KWBmRoAQlbQEPEAbm/lcuIGpO8q9YR3sk9BNEq1LbsQIttSPrhnAK02WqTC00dTYNDhU3+TNG4
	2jKDB/vX6L8YZYnVsjtFGHkbV8VyAlTDJwsbABCcytbt8QdeYGq7AteaxiU2e5FGEYQmlnAtAhk
	/CRjpkCBKkAUGKD0y8JesLBNQ7sL8AdA6g62JO1yJ8t3Zt4DwgOru69T5UP8ITVI+6l2kh762Oe
	TLzJx0J5EDDVDUJpC2UZHTXNQr210sQ6r/9LyNdH0uZiqdRud8npBf
X-Received: by 2002:a05:6512:3410:b0:5c3:a5f0:f607 with SMTP id 2adb3069b0e04-5c51897d393mr1533089e87.53.1797258846764;
        Mon, 14 Dec 2026 06:34:06 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89b67sm1464436e87.21.2026.12.14.06.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:34:06 -0800 (PST)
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
Cc: Sumit Semwal <sumits@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH 2/2] drm/panel: novatek-nt36672a: Add Tianma panel for Lenovo S5 Pro
Date: Mon, 14 Dec 2026 16:33:51 +0200
Message-ID: <20261214143351.94173-3-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214143351.94173-1-gabin278@gmail.com>
References: <20261214143351.94173-1-gabin278@gmail.com>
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

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
 .../gpu/drm/panel/panel-novatek-nt36672a.c    | 152 ++++++++++++++++++
 1 file changed, 152 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c b/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
index a5c1b1b8113b..7550810be019 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
@@ -710,6 +710,124 @@ static void txd_x00td_deinit_cmds(struct mipi_dsi_multi_context *dsi_ctx)
 	mipi_dsi_msleep(dsi_ctx, 120);
 }
 
+static void tianma_sprout_init_cmds(struct mipi_dsi_multi_context *dsi_ctx)
+{
+	u8 reg;
+
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x22);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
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
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x10);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_WRITE_POWER_SAVE, 0x81);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x25);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x18, 0x96);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x19, 0x0b);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x10);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb0, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_SET_DISPLAY_BRIGHTNESS, 0xff);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_WRITE_CONTROL_DISPLAY, 0x24);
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
 
@@ -888,6 +1006,39 @@ static const struct nt36672a_panel_desc txd_x00td_panel_desc = {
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
@@ -947,6 +1098,7 @@ static const struct of_device_id panel_nt36672a_match[] = {
 	{ .compatible = "shenchao,fhdplus-video", .data = &shenchao_lavender_panel_desc },
 	{ .compatible = "tianma,fhd-video", .data = &tianma_fhd_video_panel_desc },
 	{ .compatible = "tianma,tl060fvxs16-00", .data = &tianma_jasmine_panel_desc },
+	{ .compatible = "tianma,tl062fvmc32-01", .data = &tianma_sprout_panel_desc },
 	{ .compatible = "tianma,tl063fvmc43-02", .data = &tianmaplus_e7t_tulip_panel_desc },
 	{ .compatible = "tianma,tl063fvmca01-00", .data = &tianma_lavender_panel_desc },
 	{ .compatible = "txdkj,txdi600yanpa-43v3", .data = &txd_x00td_panel_desc },
-- 
2.53.0

