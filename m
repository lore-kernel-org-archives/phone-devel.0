Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605511;
	b=faLdSu3vrBu4xYjFYhgY2jqLZvL7kbr95Oa12tGpdsCpsiCU9krXgxcSJQGSnZC4Crhy
	 nYarkKpW8QDXK0DJeu8EhL/FhoG5gjxsJmm3msERk7JmxppL6RXPUAfClMBmPwpmdMHLq
	 l6NV8hDQkPtAcjQdS686LPmZg8RthtTn8ZgpTcXgrTfzmraNBdekvE553Hv56GvIvGKDb
	 99iYt90W00AQZPKRtcC5wxdqWGSPkzVjI3R0qUlB4VyJ+/wXb8A6RMeyCBhdBJTXWYBtX
	 brH5OnkC0EQbWTcNo5hiFKAf9MENwLy6tu2Tp3OwH+T4pYILyU0GdYv8GOzdXZgal/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=IngcDAmLtlEj56bGcNY3RpKMzucBNirLY8C2bJLoVnQ=;
	b=JEAas7HlBhInob3IFOOyt+KlA947qd1AA+iXl7f6TOOcZCUdgv0AzWLsS6Yqv9JOFWLw
	 LUOhBNoqCxSkv7w/833jfUpZfr8YNXZAwiEnwQrbzZUhOBDPV7sNs1C8C4AR16gzk2RnM
	 hbzn9yzHdqczkNYqImjYqcwU+6Sq56K2cwSr68gCfgeIEEPcU1ioXXlyrZMkBBhQefNKi
	 fv6A1FIjsQ4YlT/35S/PaRia2errLcKgAGJGzCRhe+YGMfA6jtduSIB/CwbO7m8E9SbGx
	 6NRY8RZBE88oas7G7KHiFyPES1XzXjRaRr4f44/NkAmvDt/P3jqzBQXqkypkHiZD7Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=r11Hn0j5;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69C7606A32F
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 14:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A69C7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=r11Hn0j5
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c56c8410f28so115995266b.0
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 06:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797605509; x=1798210309; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IngcDAmLtlEj56bGcNY3RpKMzucBNirLY8C2bJLoVnQ=;
        b=r11Hn0j5geT6Flbu6PRmfLe6KFvRK7bhxUKx6l5yqmKD0/aHIQhqLCCFqBNtStKCcT
         4AJ1XKUDrN4zpU8y4Ge2/mEPrpudGo4gtFPtpnLWP19iLjeTDC0Xa1vMvWBeldFX0osV
         TtxU0fsk5cPl1Exur/H/kvlW9MLtbkFCK03rQ0wlbscDPfyMxYsTEzyzAI6yS5XaHHvX
         wAsluzHHALcHt/FszQ06mWNXovFAXvO5IjMzmlnbmUc4SGJSNXv2EGyWcoSblyXcdQio
         0XP4uQD/aBVVRunYX2n3xZP77G3rjzxMs+eZK1m47QzPa1fc8TiWOxjqOyX2pvTM9vAU
         HE6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605509; x=1798210309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IngcDAmLtlEj56bGcNY3RpKMzucBNirLY8C2bJLoVnQ=;
        b=ds3ycishO9jom57wDU9g9ZhTAbQqCwSwY4kIWdP5SHgD/JBcXaDwemKjb70qgnSXZ5
         BFUscgTQJojH02OH/MCJMwAsyd8k9Vu8eiw3qPqksarcOmBHwhhj/pXYYzNX9vK1RWaI
         NEb2QRr4P5ps+YH6scervTFs1LW0dNEoxYlmTx63LQITGnxYse777SNZLbjdMq2Jvhet
         tX+taQIpOnIICy/0n2lNrj77P/Zlh/nOfS0cB99jZPxh63UUNMg2OQguSxH1rfeVU6ZC
         Tfp+c/OtzAWeo4vwri6Nj12lktZ1YC1X2uiWTjKsyT1QHRkfF0ulEI/26Mv0AGD8BMt1
         pzJg==
X-Forwarded-Encrypted: i=1; AL+hErFQ9FZtrkgmE54/cL8IaAB4YRKAkg4M0C8RR1xU9cUMaifw5pSQZjAO9lhAQDa5+4ubcH/9xfEUsXU5UQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEznFZBtutoUb8uPZwoE9rK1Qjj315hzZ/3342o5CTKegOWF8FV
	RXyOUqZkS802hcW92xmeLfrN3u94yCzWG5FNonsWzLeSqZ31bIZrDWVRqdPGrj5aWWQ=
X-Gm-Gg: AZFdTZfB/I//Y3O+CinkXvUPGBjQH/f/QrwQISCupDtcGhaVYbyJjEDHN597DNN3kEw
	9aLR+SI0z0TiXV+wsn8twqiTG7mFOmQK/mla0yXtDtdV87OQAUIJSpLhA7UEXyQ1eZdbAHzcyzU
	N03SSoasx4yUubWBfK01pLudXGIj2DCsYJpcdbN+yXwwxX9D6cKuaGmAWudxitL555DYAGLg/Qi
	JZd9VeqdBsOHzcKmVleQkRb2YdkGlck3j6CrNdG8JOFH+MSE6CkHzE8AOL7fZ9q5xlhEha9ehU7
	1dh0EemWjLJUUS8UZtn/dxI5Iivw3r/KTk2o5UP70ndM9mHH4w/gpGF+dUzgu3eA2ivZeuCll9M
	O97V96iTjBVX4aNfYdANkqHaWRkq7G1ef+SD9AYtNVATaZE1w2Kte4RLY0/qv1fHM1hQHLULUzm
	aWraYoPv3XwJA/u8trXMvC40PkqnqX73qhUlvyYZvBCtwPfO5Pc7lhj8UBaZH4qk+/+JjEV/KL6
	NgLsdiU30PbJp24NolhvIY2dKzMVcG5FCU59x9bCi+BO8uC8vL8iaRqQrb1hPslc4uqLkX+35jl
	+WyGlK/AcfzFGg+g4elMUGsK28Uc0cCWqZG1keJZTReJqICWnzQO/ORiDgNbyLzQ9d1pRBZx5wx
	L1CDCFBELffV4YBjfFVR1AG+6fDpL
X-Received: by 2002:a17:906:e10a:10b0:c50:8612:d441 with SMTP id a640c23a62f3a-c5991236552mr5444666b.21.1797605509216;
        Fri, 18 Dec 2026 06:51:49 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:51:48 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:47 +0100
Subject: [PATCH 1/8] drm/msm/dsi/phy: Hold runtime PM reference during
 pll_init()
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
Message-Id: <20261218-10nm-phy-fixes-v1-1-d1cf48dbd918@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=2504;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=HW2xbLE9YCUzAK+tqH8SWljRGttZB7IrOOnMq4+kya8=;
 b=m2gIy3l403IbddaToCPmImBeFKW2ZqWsSWlTT0eb/SgD78CtGVrJf3YSeiK9CIg2GYKDEMJ+m
 Wxs9yKuqmd0DzgZy4HIgsj2+YuWO8vDP9aKP7XZhIIzfryrcroVTh0H
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Commit 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL Lock issue")
moved the DSI PHY AHB ("iface") clock to pm_clk runtime PM and dropped
the dsi_phy_enable_resource() / dsi_phy_disable_resource() calls around
phy->cfg->ops.pll_init().

Although the Common Clock Framework holds a runtime PM reference while
registering the PLL clocks, ops.pll_init() implementations (such as
dsi_pll_10nm_init()) also perform direct MMIO register accesses after
clock registration returns, including msm_dsi_phy_pll_save_state() and
dsi_pll_10nm_vco_recalc_rate(). Once CCF finishes registering the clocks
and drops its runtime PM reference, those accesses run while the PHY is
runtime-suspended with the iface clock gated and read back all zeroes.

On 10nm DSI PHY (observed on Fairphone 4), dsi_10nm_pll_save_state()
then caches zero divisors for bit_clk_div and pix_clk_div. When
msm_dsi_phy_enable() later calls dsi_10nm_pll_restore_state(), it
overwrites REG_DSI_10nm_PHY_CMN_CLK_CFG0 with 0x00, triggering warnings
when clk_set_rate() walks the clock subtree:

  dsi0_pll_bit_clk: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set
  WARNING: drivers/clk/clk-divider.c:146 at divider_recalc_rate+0xb8/0xd8
  dsi0_phy_pll_out_dsiclk: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set
  WARNING: drivers/clk/clk-divider.c:146 at divider_recalc_rate+0xb8/0xd8

Hold a runtime PM reference across phy->cfg->ops.pll_init() using
pm_runtime_resume_and_get() and pm_runtime_put() so the AHB clock stays
enabled for all register accesses during PLL initialization.

Fixes: 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL Lock issue")
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Debugged and commit drafted with LLM assistance.
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
index 300b4a37e598..f46a44ea0eff 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
@@ -808,7 +808,12 @@ static int dsi_phy_driver_probe(struct platform_device *pdev)
 		return ret;
 
 	if (phy->cfg->ops.pll_init) {
+		ret = pm_runtime_resume_and_get(dev);
+		if (ret)
+			return dev_err_probe(dev, ret, "resume failed\n");
+
 		ret = phy->cfg->ops.pll_init(phy);
+		pm_runtime_put(dev);
 		if (ret)
 			return dev_err_probe(dev, ret,
 					     "PLL init failed; need separate clk driver\n");

-- 
2.56.1

