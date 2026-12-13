Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797168222;
	b=vp0h8SabITv/fdlK26eF+YB+VvoTgiXC1ulCQy0PBxspslAV2pewJ6LVqwOk3A29qT4C
	 21CV6EARatsa3Gebhsy8vgZsUEowX147vwGqWJDZhb8paQY003Mffj0WbAlfxWCKxNxra
	 nlXQsbFjV1+qxrwd8c588AEicZYcVYdV10AGznypNjPd7v2um1Fh528WGPDuCVCvgMhkI
	 geManc6LnIjGL+1jX0jRZpk07MB8e4/5W11GdAo/0Rcfvtjc1EizUzIA5SygoS5B1eD6A
	 Je3BuiDTV6XPQTQ8aDNPPze0/tsWUeVlW7WHw4Ia3dLmgBaVwLYFMOs184JsOLtzLWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168222;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=LBtT/bEYA3oVg1zwoQo3qi+sTbkeoX3jCNuO4wjhwAQ=;
	b=wTqOEZDmFIkbgYNezUqG1HrmDuNKXqBHxtdJygHiLBXpoXk8FN2I15QFLR/F+8Y0NDY3
	 q63t+vXTWa4pKe2tOR0AbLKCPGmS2GCTgvGFNjobmqUgQGATZfcY4hZHgadmLjtEpGzZk
	 dRNGMJWLynI54oUrZlmB/XBo3lxZk784sz8Qi/X6x3K7KxYV1/j8D8QDcEtrHluOFwaMq
	 7Mmlyrm8UdgN4PUXkeet63lmGHAF4EAvFcu2x3i7gNLK8CaTW/+opbmUlKqGeEWKM6rko
	 uG8tx0xm/6/hNKYwHUD3dU9HEhW2/OdCj9bKJ6zK2rgKZIb7Hj/TaT1KVr1p3WECIGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7XkhZE6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818B0606A329;
	Sun, 13 Dec 2026 13:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7XkhZE6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797168222;
	b=q5pFnJcy7r+8hHkAvKWoWkrKho90BXmwlcnN3St64nF/YcqzylFxV3gFBqagZbo5m8gG
	 HigYtZ5oV93/a8KLK/YBXfFf4ypnFNzzD+bZPMtXnn42XwsXwJkDLWFs0cFLZPSgUr+GM
	 n/Q35pKskAQG/gRv+nL4ntYfy9qLNo6cMSivjuUNrQUnQ3HwewGTDdvzms31iKD0SEzYa
	 3KDOctaFFofdAAjGJPhtTCTaF4vvOE+ONZkxro134kM33X41iVQ/nHO7/g5gtanfHR2gd
	 P8wevHBtqFP2sXxwkWdB8pF9Hk+EWYtrDx/Hi0ZBJUwBv7TelADch0ItSfLyMUse/yQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797168222;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=LBtT/bEYA3oVg1zwoQo3qi+sTbkeoX3jCNuO4wjhwAQ=;
	b=A/7j+OOmeb+9gYfcPHYqFtJlkXTCttYDmoO44vLtjGSIZ8ijecdbjtyuN4i/Ct7TcRG9
	 A9N77PVHk88I817dTs9/TFitzVE/xvtKYpo9EzTE039+Bi6KuAtayk+0EZmqS6T7pdD4O
	 lk976NXSefEc8dHjNy/8icKr/CeFZpfdiv6PBQUEl3tsfhZlNQ7lygNwS2Wu4LXwq1n3D
	 tPxGIGsSZxIYOAl8nrIS0eERIMp6E4tD5eNZuTZ1u0gYMQ+3okGf6Xi+xoNjyCS7RRa89
	 Cm/etYBOVgAWQZXKItbjtodYCgqCTbUuZ7Wf4nHoReFRI3+HqGQALvcpG/o+6sWWXMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B16351F01566;
	Sun, 13 Dec 2026 13:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168222;
	bh=LBtT/bEYA3oVg1zwoQo3qi+sTbkeoX3jCNuO4wjhwAQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=a7XkhZE6OB5Mab7UTQ2xFjwg+eH27GPT0AVlHT4MrbefhwI/1izZi1Js4bg7NHCkz
	 3pC3VClX0iUeAr31Wk9gSm89pymD7pGoPFNaIoUX7rlG44hVz8yvGTwpONsga3t+MS
	 utkF7tDwl0e/vSSb1us+DB4JflX9S2j+tAeqLzQmyvys2iMcVFiuFlmSj4FVku0NqH
	 b4J3bUVhiA0xT9JHX1PT8XdLwz688+M55w51dAoXT32TZqA5mIvwfCCxdW0kJvrNpL
	 T2hrkNJyH8FfXFMgDp/EUYZURX9VYCrKS6eqx9PEIgDsHlqH0bEVHUk8miGXqpsDyL
	 ccnlyZkCW/6cA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3C557534B8;
	Sun, 13 Dec 2026 13:23:41 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Subject: [PATCH v2 0/3] Link fuel gauge to a charger and resolve default
 defconfig dependencies
Date: Sun, 13 Dec 2026 14:23:35 +0100
Message-Id: <20261213-oneplus-link-bq-fg-v2-0-971328fc8f8e@ixit.cz>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0Jm7RjaGCquvIdhQdsBRkmBFghKe
 ncB9y5f8v77KwTyTAFuyQqeZg7cuQ3kKQHTlK4mZLsxyFRmQgqJnaO+nQK27F6oB6xqJMqVNrl
 V1hJsw95TxcsRfRQ/DpN+khn30m40HMbOv4/XWeze34NZoEBSWZ7J8qouVXrnhcez+UARY/wCC
 05tM8QAAAA=
X-Change-ID: 20261212-oneplus-link-bq-fg-ee97bc9d7dde
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1368; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=FJ9ubDSa6TWgrDhiXrN2XW2XlrBfxU5MQYQWH0Y87Gs=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrHpxcKe3adS1NN9Owng+J96f4tzz9BPk8LaDwM
 SDtp5maPl+JAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCax6cXAAKCRBgAj/E00kg
 ci6kEACjm7LHu3aTVvW02+8HA/IFmSNBoRZB3XjXAhUTI3BwdaCUBSQZRcAAZdEtJKXlCxr/vjB
 WXIMV/HSF5khKw6VvgFanA8p4P5PXMakj1fa6F92ReqnqJeDBo0c2NtCBoiNpvT1jWs8pbS5hAx
 a0X++deSVAN0WSyDHSd/jZnYfHSgpCV6Vm7ppXg1lUXQNK7r8ExOvhNo0tTe2iK1ZhXx0FWeAb/
 ybaNWzhtvgIvUnIkKSA5GrlS3kheXPni0iTBMn9ndcpXeyWOZ0IvbDoGBy5IhFkJIqeJOgM3B2i
 sHhN6APk0u11rJkMTSJvMfD2jcQ132/oQcWoMpeuFFvjooo/gpuDev/XkAs/WQ92up5GXdPrqir
 hG+QPRhJDJR9gfpNtX1QKpvHmOMqrToJbcOLizdh5zGi5UWbqs7STLK+lSt7y3WVsnSBPYvr4kh
 MAoL0+VeysYuDfR96nLCly73CkEur5cgFwbh0S05DdNhG7dOrxpUGI4LfsTr3/oHi4eXvK0bgr6
 11E2Kdmc98BKLlIWRsiADpYslTo2HjeX63nioinZA4/OxY+7pa3olgYSDbKt2OVsV4YiK2om1oV
 c9hNEr9T1Syw7zGBYba7UmSgyE8OhAWWIr9i789s8JPF57QSboj3FgTGbiUsbeTtXL8waLNn/RV
 7fTeEKc+GQJ+55Q==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz

This patchset will leave us with fuel gauge, charger and RRADC properly
loaded at the boot time, without need of custom (downstream)
sdm845.config.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
Changes in v2:
- Moved bq27xxx from compiled-in to module.
- Added defconfig entries for charger and RRADC. (Sashiko)
- Link to v1: https://patch.msgid.link/20261212-oneplus-link-bq-fg-v1-1-e76962a874f0@ixit.cz

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: phone-devel@vger.kernel.org

---
David Heidelberg (3):
      arm64: defconfig: Move bq27xxx into a module
      arm64: defconfig: Add modules for Qualcomm charger and RRADC
      arm64: dts: qcom: sdm845-oneplus: Link fuel gauge to charger

 arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi | 2 ++
 arch/arm64/configs/defconfig                        | 4 +++-
 2 files changed, 5 insertions(+), 1 deletion(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261212-oneplus-link-bq-fg-ee97bc9d7dde

Best regards,
--  
David Heidelberg <david@ixit.cz>


