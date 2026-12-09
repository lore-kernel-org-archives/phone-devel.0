Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840154;
	b=YM3fBSWRGABV+00Vkh8ms/KOQaPg8qsTCXK3R978QEyIqL0COCgWhFxzIZqFUxnQOvA/
	 qIkBA5xNQklILB1ryzS8dJcCuyNnfDGC/OTcfdRMV77CwWTrrzW6Iz9bxCURnTsQf8iED
	 vrgkPJsfYfHqh9zEM49WxIXjZuo/hO36C8F8UtA1iN6WkT2BewfJeDOWQPM1mUhPs6esd
	 BJcn0017yjK2kLJkCuNxQ8YAGCIVim7zceU+ipU3tf91q2ZYMnNKt4H5fY688KgzKvG2N
	 PC7nfmrvohACvgiTJUIeaCW5IxxI34z7QmbnIHmxlrHavdaOjJo/hsjgtcjetPn1uEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840154;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5SHAcJPulCqbQ5LNWQ7TSyGksjDzN9QUi1JuPvbqbf8=;
	b=H//51Yq3nXu/PN1QpuWnSL7vN7v+LcSNqlKLqzbA1rbXBG/psbFD74IuuUA3ZBtrHegJ
	 +X/YRjkuYiaq6703pRwJFG4a3DRUSenOATuTiM5f03AplJpkTW3D1lhitrZeySHUuzH6q
	 ybwARa0tBOusfjWGpj+FOSHxbrQvQZqvfKZ27DTZRT7NY9DJE+yrbQJnAUAvUF/XWxctc
	 XJ1gr3gTs6a1xtNSAYHk8LqwD4YJZwz4+UjqVsPPF0ZruqZa+GoaNJ1++Uh/yCWT9OINZ
	 DahJN/8bRQJ2iBG9B3CSLLYlK4BzFz3gCv/W8TDoTKRPlbI1I7jjLXWBZGjt79tllwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCgIuKxX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C00606A31A;
	Wed,  9 Dec 2026 18:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCgIuKxX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796840153;
	b=w/0rf9wDIzdgUKqTsP9UgEopwAScKdgQcOHt2EC38pH0MzDy9qbV+o8iWUSV1l2IGmh4
	 5MWfjceXaphEvEsrvGUw1dNEIlNXJhkJGpRGxdcBI3VVSQCJngmnWSWhh7GatsLPWjIMs
	 B12hSUumyKr5RMoUBLVSuKcMC660V/n4D+wA8RnUFua7bKhutl/c9DGDqwDrBjzvVK7eS
	 o2Q++rBeW0rhsA7thn3Ap1EBd8Op1Lj7Txa6VJT6GiTRVzhGjhtz7anlVxjRswEW46a+H
	 JZXRRMNf+vCoUCh78SC7hu59dWZTZlv6cvujAzn9NR7fwaaP4uvwe/CzB72bTb+4rUQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796840153;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5SHAcJPulCqbQ5LNWQ7TSyGksjDzN9QUi1JuPvbqbf8=;
	b=HVZt9RKC176tISjNvOB7Sli3uH5PxfdaFHe9qxeB5vPfLJuB8X8+TiwMLD+kXhfIcKXM
	 fDnsRlf2XE64E8PKcxZzLM10Hdam6AGEfOGM9G4gQ2JFrhnckgO/CU2FoMG1g9XcEFapw
	 iX6bL6lEZIqc51m0qlMK22t0tfOoPtkER8DSHgTW9TLWwRGncYMg4E3P8hqxY7m8NGeTq
	 A1GAC6x4VHYpKj+p+KOXZtrpOe9Lc20Nyw1yUep4Tqt4BtDJQXSV6IYbUWTWj/PyNpzIM
	 nMiYjpMvLdtWTQMkdB+WHQzzOZWw9Ej6C92MMdopizq8m5Mw4Gp1pBcDmhLm0JggQDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E8221F0092B;
	Wed,  9 Dec 2026 18:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840153;
	bh=5SHAcJPulCqbQ5LNWQ7TSyGksjDzN9QUi1JuPvbqbf8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=DCgIuKxXeQmz/3o+qALGBnK5JEdiVdGJJAi2gj8Oz2dkA0/jQr8L2MtMDH48I3w3N
	 nXNQhWJifL6sZSvK5sQCuUDtuLnrH8+4Bp/zt2cNyfG1xoqAu4D0BLcFYyfektdzzt
	 /Ls1wiFP9elXrk3a+YaPUuYH8iTmJQi4uZLsFkpHbZXQ7ItGrk+T5iEeD2x9GuBbaV
	 oKRn4p/piv7wqvNiEcMhBWp1ZM6DNYUEbWxEyEs0LsKJkREZ/uUI08oADzNkwYybJ6
	 M3xIoA0jym7U7/ODYI6hhG2lZMVSRgU7O+FAVMkNcfzIt6NHDedlqd/mo2tI7HLHpQ
	 PHcA92NxmTZvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 838D051ADA;
	Wed,  9 Dec 2026 18:15:52 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Subject: [PATCH 0/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Follow-up
 fixes
Date: Wed, 09 Dec 2026 19:15:45 +0100
Message-Id: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw7CMAxEr1J5jaFNQyq4CmKRj0uC1A92ipCq3
 p0Ulm9m3qwgxIkErtUKTO8kaRoLNIcKfLTjgzCFwqBqZRpVX3CZJTPZAZPEbBlDFuzThwSDIV2
 3unVd56H4M9OvKPrt/mdZ3JN83g/3hbNC6NiOPu7Ry0/DyfJgNPYTY3c8w7Z9AdYGWJOiAAAA
X-Change-ID: 20261209-upstream-ishtar-dts-fixes-d6e40343b77c
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796840151; l=1619;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=tJU4KJfjXne/42UjQYRlDK48WR3z6McqmRtMmsaT2iQ=;
 b=uf7tbug8qj5Y+UT72NqDW6bbtIQIxGMqI9laQkQWKvG/t9H0IU+TAwiss/LZgp8g0nsRSYY43
 HN/Q7Ub1YwsA29YFyUOnrJhXuxJw+Rr42fE/Y48sU8Nk4K0T4s5iPsZ
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com

Fixes for the Xiaomi 13 Ultra devicetree applied as d8c28a57051b, from
an automated review of v1 [1] that I only acted on after it had been
applied: a reserved-memory overlap, the PM8550VS PMICs left disabled,
the PM8010 LDO6 input, the sleep clock and a node name.

Tested on the phone: no reserved-memory overlap warning at boot, the
PM8550VS temperature alarms and thermal zones are registered, no
regulator errors; dtbs_check W=1 reports nothing for this board.

Two points of that review do not apply to this board: orientation-gpios
(pmic_glink_altmode sets the switch orientation on every notification,
and GPIO 11 is one line of an I2C pair here) and a vcc-supply for the
FSA4480 (optional in the binding, and the vendor devicetree names no
supply for it).

[1] https://sashiko.dev/#/patchset/20261204-upstream-ishtar-dts-v1-0-b11242304cd1@gmail.com

---
Zhongyuan Zhang (5):
      arm64: dts: qcom: sm8550-xiaomi-ishtar: Drop the overlapping AOP image region
      arm64: dts: qcom: sm8550-xiaomi-ishtar: Enable the PM8550VS PMICs
      arm64: dts: qcom: sm8550-xiaomi-ishtar: Supply PM8010 LDO6 from BOB1
      arm64: dts: qcom: sm8550-xiaomi-ishtar: Correct the sleep clock frequency
      arm64: dts: qcom: sm8550-xiaomi-ishtar: Rename the VPH_PWR regulator node

 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts | 49 +++++++++++++----------
 1 file changed, 28 insertions(+), 21 deletions(-)
---
base-commit: 6c353dcfe604092f223c2b4f133925a1c4a9d07b
change-id: 20261209-upstream-ishtar-dts-fixes-d6e40343b77c

Best regards,
--  
Zhongyuan Zhang <zhongyuan026@gmail.com>


