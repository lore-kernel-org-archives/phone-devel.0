Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840154;
	b=dIMK1wUutzozfKdtNTm6N+CprpyBqXCtGibahqxnboUhU5CqpovpHd/RJaQ73Tt1HXhl
	 05fby0GicAjA3ONuOwcEFpVzrXcx4CAdM6zMNsvtXBb5Loo3oWHFf2CSTaCcAy3gyjOfw
	 VvEj/vgc6YaVTTGdGAJ0ZFWDWoepanZV+h6H1ohXwKRuLKflfS/fW+EpuXosCTzuhRxnJ
	 GRS4EBapcWg9sgTLxfYq63ueVyGZaj4PFIdrH65mCJ42NEI37xTOMhwu2k1offxmFoFUb
	 SSYJHrG14ZQPhZNsAiUCzr8QnZzNNweWzdgWoWGxkXhQOa9cywLvi6LpWdoS9Yj7XIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840154;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jAyTxX+/cHzGV2TEwnjR7qQwhfoYtXxUhYs9tvkZZvY=;
	b=01hsVvE3ynZTav6clMVclGBEzQTtYWxj6VvwcFFHvsKwpW6I25NU5YsViGyW72Ix0Ydt
	 t/x6gGfqAFr2k/VZkab3eZY98cBj9fuVqDDPAgC2ukocwnMuPY6C9qn+yk7k2YyQgzV5m
	 azHhbn1jaCoQ5KbbOh75hWKy/ut8CGN1k5SP7mktEeKgMHYaWoKx/LH4GGKHHlK8GphQV
	 V1U6MZjABiA57//7IOJf/dizxMNMXZF/DeS8HSUVf1BWLmcTarf/QHsMoqJ9jXW0wwruy
	 4Of/TW2WFeZdjejL7BBvRnAwWI38rwncAHFoOJ+E9Rbu1KnadKelrYVwazdBpZuAFYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CC6QU0AJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98203606A680;
	Wed,  9 Dec 2026 18:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CC6QU0AJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796840154;
	b=zMHjZWPv96ho6ByTPkZMmahCU19aMDC2kdQXvRhVxVLC2rNNVd1SSyTJznJEQ8Ah7+cf
	 xiictCkoiUMbxgm/Wjp9kEVMckOha254pT7KN1VhOQhdh9vSmG6ay2/zB2QEm3/IzhZTq
	 qdlsT6GlZdMNIpEeBKsObt1KUBdVRbkf2FCG+uGwYpojsD9TI9dTulUs3pa1oW0DYDb5g
	 FJxuLiHe93vdt29qBkRGzuG+L9rxFZGcTpRPqqh/trqJOj6F0Q7azN9l5ejdMJ8TFRztn
	 TTmf6Vd/plhnwT6F39CDtIoJiazUGa0ObSZm1+iQWAb9DYQWydQ6XEb05xNK9Fa0AHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796840154;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jAyTxX+/cHzGV2TEwnjR7qQwhfoYtXxUhYs9tvkZZvY=;
	b=n2zEQCt+VhXgqHb5htfzXUuzsx/3NbGCH6KfQaUk6FbEhlW9qx9BiwNaFFaXN1McRoJG
	 UHJGsn9lXHZU06IyDT3kpF1ao1rZDNLiaNcApUeDzZffbITCZ3+Z9uahLkNXGBUKBGnPS
	 PS9poOVvRJhVbraj8HySfJloTK2Xb1GT5LmHVKuks519aoAuOG1v967UrhGipc4JgbwbM
	 2KuxAUgAdsjJQyGLAIB4w/JK39wQ7DiA1JDORizXTFN7miuMC7Ct2U2qhwBzv2Sz6d9qs
	 Ii8utUqCzUc28v6G2dQiO6z1SPd6qfALtd0JzuDFJJqGlM1JMZrMj6dl00lV12veO4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D5DDB1F00A11;
	Wed,  9 Dec 2026 18:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840154;
	bh=jAyTxX+/cHzGV2TEwnjR7qQwhfoYtXxUhYs9tvkZZvY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CC6QU0AJbRTHvSc/SwWu+stwGRebYOTX6YWdtNHQSd4j2r4OpWv5tf7v+pMNSgjeJ
	 0HaSdJFrRwW52l3YR0pdyO/zaJs+B7KZmFl1a+sCkpPale8F0RknYMxn2A/id8HOHF
	 /t9o/II+9yCJS2oHSpWeTGtkM9wg5N8I/asO+vYGdi36HWlUYEmjSVx8mQ8iFbWn71
	 jCYE4HimBf4muyvBjMT8B139KPyPDeZtPdnNetbFleKd6WvUuyoVCvaDqxSc4XiG9w
	 UahAG2mE5+TLJAeI8BuRnAR2AE2tWyzjPYZhYIN7FCODUO3xL52syPaxr4EJiCM9B0
	 vKTg6PSOc2ayA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6717251AE2;
	Wed,  9 Dec 2026 18:15:53 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 19:15:48 +0100
Subject: [PATCH 3/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Supply PM8010
 LDO6 from BOB1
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
Message-Id: <20261209-upstream-ishtar-dts-fixes-v1-3-361388b8e19c@gmail.com>
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796840151; l=1114;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=V+6uqRmcfrKVVJs5CMNJtcNBv59qGSgO4E4Zu6i0tuc=;
 b=6QAQ7f4WNktEF5LL6UYs4JhfAz6Xo4i8tJevMd2LzY+YhVfqev1/y5SmClA2f9QZAq0uxzJZx
 81DqG8mzBymBml5qwZ9FitW3YImIiPMY2si+UR8/1bizgiZFZOrpbed
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhongyuan Zhang <zhongyuan026@gmail.com>

LDO6 of the PM8010 at "m" is a PLDO that this board runs at 3.2 V, but
its vdd-l6 input points at vreg_s6g_1p8, a 1.8 V rail that cannot feed
it. The other SM8550 boards take the input of a PM8010 LDO6 at 3.2 V
from BOB1 (and of one at 1.8 V from S6G). Do the same.

Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
index 700fec8ae629..79b438b40e87 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
@@ -534,7 +534,7 @@ regulators-6 {
 		vdd-l1-l2-supply = <&vreg_s4g_1p3>;
 		vdd-l3-l4-supply = <&vreg_bob2>;
 		vdd-l5-supply = <&vreg_s6g_1p8>;
-		vdd-l6-supply = <&vreg_s6g_1p8>;
+		vdd-l6-supply = <&vreg_bob1>;
 		vdd-l7-supply = <&vreg_bob1>;
 
 		vreg_l1m_1p056: ldo1 {

-- 
2.56.1


