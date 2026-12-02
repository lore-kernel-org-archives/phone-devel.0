Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252612;
	b=e2xrDeMjxqybp2VsWFzQLmJG93tjgS29dSG+FiRF33yRp4UkEAusbr3za7L2d5XW8IDW
	 oRpMsqW8JRGY79DWz90yh8Y8HkUrOaHVXAMbd7uAhsYX1hS8roEE1JaizNVKYAHPleo/W
	 AQRNhnAkILnR9cKyRDOV6NjMgHBS5fsIIUEu/T+UIEpRM01MTfT3OvubPc4I8vgosuqBd
	 iTE3lXh4Ar4KWcLn9+hC5DEkVvNJrhLNXBne4ey/hRDDEpTpaD7NFP42IW2WuSqVuoMom
	 l4vTTC7hPhU8usiiA/G4qhIOZS8lhXreStRk7ULGWnHG6VHd49tbekE56BRyNE+v0oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mczNEhVPJl8/MIUVdMy9wfHSfUYpNvQK3dAx8NHOuOY=;
	b=fkRyfBwUnczVJfZSyKsRttT6BZvZKBfI5R8gqIURDt7joooAzSWRQQ4ImDtNFIdfXbnZ
	 ghea4Kx9GeoenegAzGSsjsfP4wlz0Fp5RXjWZNa2L3/X1jgc75pXsT/reawOhn4vCNewK
	 PNP2aGwwBoQV1eBKgdVjLVBuNS8bQCplUa07Jz9vnJ7qJuWIFm/9HBxJqjH70t/qsJNfj
	 O+UeQL6zcPezbq2cnOm2WT62ujbEuDWuJpTiQMrCoURCAg5Dzgh6kYrALxJbFMvHB+TA1
	 stDPd2LT1mtUsPd6iXr0zo7SJLEavaJMYmRQhMYoPTeMYOGtrhvzHJuhcCu+K4XM/Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lczwm7Su;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFB3606A691
	for <phone-devel@vger.kernel.org>; Wed,  2 Dec 2026 23:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBFB3606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lczwm7Su
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2676223f8f.1
        for <phone-devel@vger.kernel.org>; Wed, 02 Dec 2026 15:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252610; x=1796857410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mczNEhVPJl8/MIUVdMy9wfHSfUYpNvQK3dAx8NHOuOY=;
        b=lczwm7SuXNadfUdelGgzz+VCkBdL0jHgTH5NKAm5/9NKdvvjxS2+T6E4epHt2IRLPh
         iRFFAcKMtyVB6hY4MGLIw5itTN/I8jIc1xFWr3onrMUfi3en/fYueEeHu6aREZtgRNeb
         1c0xhBWnWykCscbl+cu47zinBynhjqJ1awcYAE0ICGaFlbGcAd+EaNerEPVIrRKX7Hr3
         9YLjRtSx0CFLUNvcWSb0b5R+jMvc7K7pRqhrEXCishLuot4kkFPV6V6wgw08vtyI6EMY
         ntOHbQnlRnsExuItRyj6sCYqIWfMLJp8FG/TlsyJgvaYIOUA3w2xM+1ExNo3kvgA+78d
         PG3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252610; x=1796857410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mczNEhVPJl8/MIUVdMy9wfHSfUYpNvQK3dAx8NHOuOY=;
        b=E7dfCV60GT222Yawp7tJDvnjgMYdVS8/091iNGooD8gHt5pdLbsjoZzpO+oRjHDF7h
         Gvv4kDWMqeNLnNEBXYYnGpS00mxyu9OsiTlBIPDeToQziA1/78CHQzdRAWHhcKCOS8UK
         lC8GxoFFfoVQ3J86eYn66UjZm6iBhIwbhCoIVaqeBUWQy2CFss5P8vQ/bZUk4gd/3m47
         LSS/HLtufRO/zvAC7hIHbmgmWos4IuWcFGqs6Yaqj5M6/PYhQ4VTjwe1aDAYRvbZAuUj
         Wx7GnmBi0Fd5uDLgFAMv4bebQnJ4oxFoVTpM3ivUhx+CMBMtGaJsjz8juednK+9AcEMd
         Vw6A==
X-Forwarded-Encrypted: i=1; AL+hErENVtOZJbgzZmYQAjQhsW6i2vDaXmdjW2d5ms8gC8yZBDVaTbgy37wWXz9/nZ/EE5xexyb2RJA1VkI2ng==@vger.kernel.org
X-Gm-Message-State: APuU4Z9aY06Ro6gbRrg9wsOnIy5DsapLAlL8mDXpaS5wlwOiCT3JEeO9
	GWDh6XFkdWEMjsSP6o0DPSD8iT+fhW0N/1xtVELpNBn+vzg3PnQgWqEA
X-Gm-Gg: AZFdTZeWgFgsWBfHwQwkg5206nDCHK4kPC+TOZGRwnDK2R+GNNm+3i/99fuiEpDFSnT
	8GI0FFdfstTQoBKH/4O7MVFlqlD0uW3DxthlIGUViHMjQ2axRTbIQ9WpLOOaytdarCr+hQfMav4
	2/3wSTauFVMW1QtcxtePTSuLsr/HKXag3rXJzPeEiucTBzsl8lYNL1q97+z3qmcGqojJEbedyLi
	P2nFcbhbP6+8bEPJ3A49qi/jGVER+eTD2NQnPNf0RI6BOYzBJOWIt5aF9MzEsQXibSQxx0rNtLc
	MQYvz4S7hxeVcptuXL7EvCCMb3r/lkuErrsQRfPjSiN0t5BB/jtUmzXNBjh02sPwULAYlhKtTfG
	zok2BBmn7neCRAJkUxYanGp6/dhkXIjSXWOhJfAAAMp7McGRXLnsWLtRy2qOYRS18qs+UJ2LMM6
	VBmNslRMkXPvNJYuX9pLYZyGv1zIRDCxylE87x3A5XvVTsBBZVdAc36ONk4rSC86BWzyn1oaB4e
	3YGmlP9MGbGSJx7+jqnosh9UzkBusFqsXBqHBnrokAbVmIozua0dj2Q6uoree33iTeC5raFfc3d
	hdc3E/312dYNv/TpqqgMq3yMstnr/aRiwSTKONF9grgDkuVCrsejijZlPLzcPw==
X-Received: by 2002:a05:6000:2506:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4abb47b0f64mr95538215f8f.37.1796252610257;
        Wed, 02 Dec 2026 15:03:30 -0800 (PST)
Received: from unknown.m0rf30.ray ([2a02:b021:8011:256b:d13a:b0f2:c168:28e9])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm81180838f8f.2.2026.12.02.15.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:03:29 -0800 (PST)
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
Subject: [PATCH v2 2/5] media: qcom: camss: Look up link frequency from the sub-device on the CSI-2 link
Date: Thu,  3 Dec 2026 00:02:59 +0100
Message-ID: <5d19d927b932406078059b4365a796e1c49f141c.1796251498.git.morf3089@gmail.com>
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

camss_find_sensor_pad() returns the pad of the first sub-device found
upstream of the CSIPHY that has the MEDIA_ENT_F_CAM_SENSOR function. This
is the pixel array for a sensor that consists of several sub-devices, such
as a MIPI CCS one, and the link frequency and the pixel rate are then
looked up from the controls of the pixel array.

The pixel array does not have a link frequency control, and the pixel rate
it has is the rate at which pixels are read out from the array, not the
one on the CSI-2 bus. The link frequency used for the CSIPHY clock and
the settle count and the pixel clock used for the VFE clock rate are then
derived from the wrong rate. On Sony IMX376 that is 800 MHz instead of
400 MHz at a 500 MHz link frequency, and the kernel warns:

  v4l2_get_link_freq_ctrl: Link frequency estimated using pixel rate:
  result might be inaccurate

The controls describing the CSI-2 bus (V4L2_CID_LINK_FREQ and the CSI-2
V4L2_CID_PIXEL_RATE) are those of the sub-device that transmits on the
bus, i.e. the one that CAMSS has bound. Return the pad of that sub-device
instead, as the other CSI-2 receiver drivers do.

For a sensor consisting of a single sub-device the result is the same.

Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
---
 drivers/media/platform/qcom/camss/camss.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index c54185c93..cf86bf04d 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -4513,6 +4513,10 @@ void camss_disable_clocks(int nclocks, struct camss_clock *clock)
  * camss_find_sensor_pad - Find the media pad via which the sensor is linked
  * @entity: Media entity to start searching from
  *
+ * The sensor pad is the source pad of the sub-device bound to CAMSS, i.e. the
+ * one that transmits on the CSI-2 bus. For a sensor made of several sub-devices
+ * this is not necessarily the pad of the pixel array.
+ *
  * Return a pointer to sensor media pad or NULL if not found
  */
 struct media_pad *camss_find_sensor_pad(struct media_entity *entity)
@@ -4530,7 +4534,7 @@ struct media_pad *camss_find_sensor_pad(struct media_entity *entity)
 
 		entity = pad->entity;
 
-		if (entity->function == MEDIA_ENT_F_CAM_SENSOR)
+		if (v4l2_get_subdev_hostdata(media_entity_to_v4l2_subdev(entity)))
 			return pad;
 	}
 }
-- 
2.56.1

