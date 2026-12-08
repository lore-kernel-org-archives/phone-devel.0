Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796755585;
	b=Fwt0AMkLeRwdeM0jI4n4Zztakgidv7Scq4lbswb0p/3Z39Wvq5sJ7ng8tTw4nmh7JVdp
	 oK4+pUdr6XUzL6lcyWAU198vSSWfGjRc7vviQ5j28wZtJ8i7/LHdvt6f4stq39l18V7Vf
	 syuWHWyWi0smaZ6TBNIgScNCqKp69EIUa1nwZp3oyOWSsefC9KmKOTWB3JkTNwmha57x7
	 +lYTGJPx6SMw5sTgmRa+mMO9PP3WsfT2lZRTgvsMIwyeVFoXaDYnjKwGyILBHdL8GaCRw
	 mcakGHsAxRzygAV9uSMQgothSNGmduDjg1anmsvzPbXZ6ObmrKYNanDX/Zsi3W0pPOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755585;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o02KOFiPex4ELfy/+RiYGl+X/Y38upqnawnYVJKvv8o=;
	b=zABHMH1f676H6v695Tu7D16mrGuhjdwptRlVMYMDRGFU3pE+mgC0S/33smQ1VGfQlPRY
	 fkf0KlBUNUB1CWIKDQwc4eTWs7bv7+aRmMY4qs+Y4GfO8XBAVZCjPfbF97wPQJ05ezO69
	 TPilLiq18z21G4H4rXvYL/sdPUoXzkwnquzH+42Pr3uiYCngey0zVaf9pCk17F+qCQtFH
	 qyQQTCAJePmIxV3jnQTR3Uq6IlTSDIr6XoW+ViyRFv9jU+CfGl3T6AYKdk0al63btb/q3
	 aoEznb8czWOTeMqqA99NHoLPINmA9ktDaquDU0D6UUN7MJNJCsoz5GrkshViNtD2ljA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIjQqyP+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A6A1606A31D;
	Tue,  8 Dec 2026 18:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIjQqyP+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796755584;
	b=SRIoHj0fIVtKe91W5sSTl4zgjAvf3itrf1l3eosZFyAfRHYZf6+BLSjkqZzSHOwfyITC
	 MEzUfI4MjkPAlu0wZCSKnwa8GMc9pc5vecnvqdgN7D7zV8zE814lmDYYt9+X0TDnXMNKX
	 /H48VMFIsb/BNKIgbjNn9qlbRZzGBujBu7EQ+3MnbFWxK9ZHszAHbCt8n0+GD4JLHpj0h
	 NIWV895FKMgy+L9b7lNb3nHMxOcIyOnC+M5W+MtVn7puAUdPOqoqqIeto8sa1hyLeKHbC
	 bJbjqHCjkpBa9afdTH/x7xrSCZg9Eino9YWGXt5dYFActGG3OazYDEU6pdKVPPov1Kw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796755584;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o02KOFiPex4ELfy/+RiYGl+X/Y38upqnawnYVJKvv8o=;
	b=z5PI8ywLw5pI5cCfd+W6BhCjPw2CPdrJJLo+Nczy0nb0xm/R040ButkU1vvusxkh03BU
	 orsPAbx8MWvzO6aqx+vzMsotAVyKgO9OqvD/d7TtVZyi3axh/L+BM1Ew+f5VWcC8wf4C+
	 v9L7VOg/0SV6JJC/lne7VyK1m+8AlIqO/PH+l9sKQSWzpgZQmBBr70Zap8Eo/OKQSfO08
	 AF4paR2a2sf26XJbwTH8jMbQALAt1ctW4wVgmx82qXK0l2QpswfWrHBxES41rmprf+Kmi
	 h3UanAQ7zBWtKZ3CxAp2KSKTD2EMNPyIjKWG5D78RVzk2TAmqsyw0DJnVKNNXRYoZfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 718871F00936;
	Tue,  8 Dec 2026 18:46:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755584;
	bh=o02KOFiPex4ELfy/+RiYGl+X/Y38upqnawnYVJKvv8o=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kIjQqyP+YM+ihKnrZiDYOSGY3rZxciwN6p64cNmYf58Hi4g2cMzIFAeTeSaEUrDM+
	 Uv5t0CxE4PouDYEtz0KVl+ZARQGqSUI4QMvDkzS0vFSyx4gicE+j3Tg1kv9uhEwGKJ
	 Dn+uSMzTW24fVPsRdgCMEv0Z/aO/CztmbQA77Qb4PDT7pbFu92G+Pgw6j722i69Gt3
	 92BtsdOkoELd1iUhn4LymyLG2o5k7Q518fE3UnR5/VHkq5LupPPbxGHL+xmeVxYOx2
	 3ZL0lKpTbqfHVw4vgInfhrJE9jD1gx7duqgq3pv6qeHhLpRxEv7mj6eeQL4nYqZb2w
	 JtNpxmMZ3Tbqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E21FF51499;
	Tue,  8 Dec 2026 18:46:23 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 19:46:22 +0100
Subject: [PATCH] wifi: ath12k: skip hardware rfkill setup on the Xiaomi 13
 Ultra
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
Message-Id: <20261208-upstream-ishtar-ath12k-v1-1-c884a13a310b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CMBBFr0Jm7UTaSI1exbiYlsFWQyUzxZAQ7
 i7V5fv5762gLIkVrs0Kwp+k6Z13MIcGQqT8YEz9zmBb64xtTzhPWoRpxKSxkCCVaOwLz6E3rgt
 uoEsHuzwJD2n5hW/3P+vsnxxKrdWHJ2X0QjnEOmVeynEkLSywbV/IPRmamAAAAA==
X-Change-ID: 20261204-upstream-ishtar-ath12k-7cd165c6fa95
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 phone-devel@vger.kernel.org, Zhongyuan Zhang <zhongyuan026@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796755583; l=1975;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=RN87zal1u4esQSWUtyapd1aBpgeIdSRpcu73lUB8/gs=;
 b=Dd3gjxrvInIoG8idKZ3AehKJt9BcU6gRxZjodvTD7LOCvz02AyMML1+xKSy1A3J2wY7eEHLlc
 S98muKRiLDTDOFb0HGzVhOHCZcU5q8WvbPpOdfsH0fsu8Jx4nE9Hr7E
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhongyuan Zhang <zhongyuan026@gmail.com>

On the Xiaomi 13 Ultra (SM8550, WCN7850 on PCIe), the WCN7850
hardware rfkill input reads as "radio off", as on the Microsoft
Surface machines already in the table, so Wi-Fi stays hard-blocked
and the interface cannot be brought up:

  phy0: wlan soft=0 hard=1

Add the board to the broken rfkill table.

Tested on the Xiaomi 13 Ultra with next-20261203 and the board device
tree: without this change the interface is hard-blocked; with it the
block is gone, and the interface scans and connects to an access
point.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
---
The board device tree (compatible "xiaomi,ishtar") was applied to the
qcom tree by Bjorn (commit d8c28a57051b, "arm64: dts: qcom: Add Xiaomi
13 Ultra"):
https://lore.kernel.org/r/20261204-upstream-ishtar-dts-v1-0-b11242304cd1@gmail.com

Tool use (Documentation/process/generated-content.rst): this one-line
patch and its description were prepared with an AI coding assistant,
Claude (claude-opus-5-5), credited in the Assisted-by: tag, which also
ran the test on the phone. I reviewed the patch and take responsibility
for it.
---
 drivers/net/wireless/ath/ath12k/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 6e0bb1fecc09..bfc0edfc3257 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -87,6 +87,7 @@ static const struct ath12k_core_broken_rfkill_table {
 	{ ATH12K_HW_WCN7850_HW20, "microsoft,denali" },
 	{ ATH12K_HW_WCN7850_HW20, "microsoft,romulus13" },
 	{ ATH12K_HW_WCN7850_HW20, "microsoft,romulus15" },
+	{ ATH12K_HW_WCN7850_HW20, "xiaomi,ishtar" },
 	{ /* Sentinel */ }
 };
 

---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261204-upstream-ishtar-ath12k-7cd165c6fa95

Best regards,
--  
Zhongyuan Zhang <zhongyuan026@gmail.com>


