Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605515;
	b=mfHrilIitzvXgo+/YJtVRK7JlKaH4S8TifIhABEkbysUeeSa+l4BZGMU+kly1ePnjzHt
	 1b9+CXYhWx4Q/e8YcSQk+uidQUBj1Ifa6rVs9l9cRvs88is5ZoCmONtDQQu22jgk4lmcN
	 kFxzjDfId/l6uzSmYObwsT0BIirpgoh7H9lvN5y9SI6jrovwbC4F6eGROGscUu4UUs9it
	 RoaoGAehEsA3nBkg6CdPQFW4rvHclEVXL5qe69T81mPqmAp7/k/80YdgztjnWnoqg2+H4
	 2v33QpxunwFDkB6e9gMsn1p/OWxAQCpTIntYQg+zjyERO9OVsf2+Riie/g3rybBXOow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=zVkkuwOs8h8A1Oz6ssebbfciRoM8sOp09wOL9l7ePlg=;
	b=znMagVTW6u1nVucZj6FqJ7we46a43UYTHAqlkOQNvCopwBF0/P/FnzMj9O1/XsGklxYZ
	 YJ6lxQix8R/mp1URBcTnedLRXi1Qw6MAnNSsllPRdvq59Xri49+C9A9AOMATbKVTShtfM
	 4EEYR/Cjr9gb+eietWHVxn7E4Gp3HUB6x36mySwb6fkjheTCaGguTkelnimzDv+9+FI4f
	 Q2CMJUmczBo9GWxtFDlU9Os46Vc6hwE9PKqH+S9orWhd/qPKlUXcTCq3pvBAZKwMKfx5Y
	 qmVSax4Yx/8yEEThpGwOqf8jM7BanluLdRMguESUT4QHvx33Upx8njhyRfHQFqEla6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=3mWMKkuV;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78754606A683
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 14:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78754606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=3mWMKkuV
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2338960a12.2
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 06:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797605514; x=1798210314; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zVkkuwOs8h8A1Oz6ssebbfciRoM8sOp09wOL9l7ePlg=;
        b=3mWMKkuVZLbhtwefth7stsIE7EgpfVLzjjBqMRjwHb+hIhpimJIqCrbCMNUa8nIHmJ
         7KwRIg958YhNZLHdZ86lReCflcnoQQX6tujLMUPWbHPXNWYfZKTyM71HIAj4W/sI66z5
         bzaxY1qD9JIZ+QgggwXuTAGmv42nPupwNPnOasSRIBcu8uuzHZy5wyYAtn9fcPjtMBBz
         RiydSLk7Zx9tUP14F6IT0RY/XHu6tMt1ngnvfCVpvDpj1J4Khcu6xakUqvwKcbvV9fos
         XjIltdwkE1lV1noHiwq7yo0EzsT/DCTOg4GMfxopE/vTr2llC4PNbrcv7j1+YL2zEVvR
         NJQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605514; x=1798210314;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVkkuwOs8h8A1Oz6ssebbfciRoM8sOp09wOL9l7ePlg=;
        b=wqgFpRCbdcJUFUmYUPi0P+2qCZaq3UIukxDzxNnnEEa0N7kdMbtPDvvnTAA6fN7He0
         F0eO4lCHAlwZw5rMrwVbJ9EZ3rSlTA+btuYgFGHmc/xgTdKwGbcKzEy4FlXCY1s7wi49
         HgJ6rEW98edtQPERx1xtVxAQVDbmiDBxmZvb6cBfxO5ACE9HHnio8VrkS/exWELwWeGQ
         3QHGQBa4sRzvyf7nxjpUBrEW+Cc92MyOd6M0lFH+mXdEur2w+SvfI5vGtWvMp7CHvd2u
         w4n6U4fRkmmv0JItfIo0InXUSQc185zIkaBVdPjxvOYgsWhnqTazfqfIOaT6O69DOIVl
         ThDQ==
X-Forwarded-Encrypted: i=1; AL+hErGbgXyqj+jrIdopp30n5vDtoTdZvwA1okAHOqSyTEm7CIolsi+KhqoCyh9x+NlR64bb3r7PrbNM5OWtdw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzmhYguckb9YJ9YN3fNwmIMP5uMryiXeVFi5o/DAMKWTG1uAHj
	NT4aiSrw9z11rTq0lWonmcnN6cH2VE2hWanO+ppupsh4mUqdvoqeOfdu9MArlFcHPjo=
X-Gm-Gg: AZFdTZeZVxEB1x14wZGA6B5qzi89TPvPoJfsag12KCjhbwJfss+eTtDbVLe7r8utIeh
	sjpy07UFwQH2NB1bgejtkOqDgNC0K72HKMHaBm2otBfzuybam8X0kBbOQimjaj2f2cMdcdq57xL
	/UWyATyXs9sp2D1X+MvaW7zReg5ZyXuqY0GX4VolaIYNfjriyyYC68rBLCuOTnOYc3jDiSqANTd
	RTArOKS1PeB8ujbpwI7eeu697PcxhQnEviTyuPEcT5jzVGaHar8USbfuyZQJXWt7wj+x0+aB+IY
	lB+hOnmnY8tgLEKqvNlwvBx20k8xMIisqGBUuZWcHlHLz0OJgptNydM16XfcwN9eR/2FwEfpSde
	m55TMMwnolSsSLis0DekoLu7FH46QZcEccB6CxMz6UGJvsvbbGntUgT0tq+4zNvM7xxusUXjgFj
	kb2decm82dkeGRUyfAi5lSEUNm+xHPv+ASn72TU8h7R8qnMsg1L+ZRwRXFSO7iI0lHPdO7AH0ZG
	mVwTltT2rk0Z3y1KZktUyYwDWnVW0EEivcRSjjO7p7XQs/iFcl/UvNZqSG5NUfz+nXNf5i3PsKF
	uiyBBAP/Gs8wh499dmhdAna7anq/n2+I2J0F9addXqx9AJLjJcuC1YPyLEQoI7mrUza6/J7whzL
	j6ER9YjkJL+Ag8gaT3FJOiBjSwJKb
X-Received: by 2002:a17:907:3d06:b0:c50:5545:b66f with SMTP id a640c23a62f3a-c56bfb6d879mr198934966b.23.1797605513891;
        Fri, 18 Dec 2026 06:51:53 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:51:53 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:54 +0100
Subject: [PATCH 8/8] drm/msm/dsi_phy_10nm: power up the digital top before
 starting the PLL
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
Message-Id: <20261218-10nm-phy-fixes-v1-8-d1cf48dbd918@fairphone.com>
References: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
In-Reply-To: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=1921;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=GN7z41zDPjT0aarQcyeR74+lrCVO/eVclxg8GyI4++Q=;
 b=ZuGStB/9hrSnOLtn2uF+IFLs/jCMKyN1MHNPTyY7yo11mgQ7hQIvSM/PGTQFue3U9r9XtEAlI
 NoReR5RiXRPDiHpKJ3REfYVJ/3hCCkRxk7rKoMHi8W5Uy5e5pZbTamT
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

dsi_pll_10nm_vco_prepare() de-asserts PLL_SHUTDOWNB and starts the PLL,
but leaves the PHY digital top powered down; only dsi_10nm_phy_enable()
sets DIGTOP_PWRDN_B. The PLL cannot lock in that state.

[    0.507234] msm_dsi_phy ae94400.phy: [drm:dsi_pll_10nm_vco_prepare] *ERROR* DSI PLL(0) lock failed, status=0x00000000
[    0.507320] msm_dsi_phy ae94400.phy: [drm:dsi_pll_10nm_vco_prepare] *ERROR* PLL(0) lock failed
[    0.507375] ------------[ cut here ]------------
[    0.507400] dsi0_phy_pll_out_dsiclk already disabled

Inspired by a change for dsi_phy_7nm by Dmitry Baryshkov.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index 686f3a02199f..4b4ceceb473e 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -332,7 +332,8 @@ static void dsi_pll_disable_pll_bias(struct dsi_pll_10nm *pll)
 	} /* else: == 0 */
 
 	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
-	data &= ~DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
+	data &= ~(DSI_10nm_PHY_CMN_CTRL_0_DIGTOP_PWRDN_B |
+		  DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB);
 
 	writel(0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
 	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
@@ -353,7 +354,8 @@ static void dsi_pll_enable_pll_bias(struct dsi_pll_10nm *pll)
 	}
 
 	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
-	data |= DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
+	data |= DSI_10nm_PHY_CMN_CTRL_0_DIGTOP_PWRDN_B |
+		DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
 	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 
 	writel(0xc0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);

-- 
2.56.1

