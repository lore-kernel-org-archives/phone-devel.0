Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797168222;
	b=HGnFv3sETZnQqhjWst+/NNYNAEkiPQnxGf+36Yo/uEb/kj9LCH9Lvz5W+13sIRxkZipP
	 pthc8MonQ7g3bFkvP96KZ0ktY78Ox7jOe3AGtJCrc1njB5bUGhzUIvSNm4WXL5pm/srCm
	 eLg1gbHV83uOwWe8cNBqN7vNAx5ZC8cuMqvK8Tc6OtHRzVnrXGfBX6uiXfm/p2NM2i4lQ
	 aqOzEpGiDyARr8TgI2WKmq+TGRrovzMUsNZauDwvoCfy7N8t58fJwC4Y12rY2rH+Y7HRX
	 bdUPoJMWgqTGmpFm7tVrFxP6wD12CiLJtyIleHHaRFA/K8KE/P0UkqHuwrBC1toKNxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168222;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ODFpZthaQrRSxtHXOuWRcJv2+/VWfZ2oaDzsUTLmsRQ=;
	b=BGEy6MkB/oqNSD9IUwbwQHi21ZYpbzPDqw/+12XGBA71YQSof0o+Hco6GBHWpDTxzxY4
	 kjkEi3762MC+dNY4HUbRB4aBer8iJl+YVfMAcygs/NbOEuNIPAruZZ0WOdb34aoDHEOgn
	 G2ZxTTovIXFNqPjiDmI/VC3q3ffem+BjkmPpzzAJcqK4ACE/7UYVaodq9fST3p1cFLg8c
	 pefgpnSTwTbOjyGf7Ahk3JpKzhEvvZwJYURsSgG7gjl8UyCkVyDv6z4JtJvDuysY06Htm
	 OLJnooVwbGeyMhznjoODqlPI5C6bd8+3pM6m9XDCewxOzAjqyLaRS1GnDTBtiDme3MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvdQrCaP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA72606A338;
	Sun, 13 Dec 2026 13:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvdQrCaP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797168222;
	b=nnSrLJPcExLkatkM3gxPS4pBYenLSSUcIYmctO3a0E+x98pM6dtNteoavlGcjPpj8xAr
	 BwP+IJE57I3HAblafU1ATKZULg0hyHVhI8byXsNcL6/ryLp4PsUaAn+7mcV7fms3A+CtK
	 cO34NACudy9HtkGT/uSTbmJcGJtoy9IuHlm0NgaCqmPBiRxLq3L4pZJrTJMP2fOsSSlnD
	 xp6J3/Sjkw+ChvGk9aFUX4EOEDckMdZDPKfmgg8ah6gjJbHnjGID5NWHlEhxSMM5HsTlm
	 riLyf6pTdnss83tqQzmdDPgCm+aR7HVah5jAWFEkJr4HV9lwlQTMCl2rfGxtU3Ei1nA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797168222;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ODFpZthaQrRSxtHXOuWRcJv2+/VWfZ2oaDzsUTLmsRQ=;
	b=oZTeiIQ81npm97mBP+0GF0M/eaLYttQbt7GLmAxrzS76/fvq7LogGsL08bYlBbQ/bicC
	 YtorkVeIiYkeLIy7J7UmrKJuJe8lho2Y2G/LX1Deh3gNpB86qWrI7Cxqs99cBsSGruYgE
	 7iEfwbcnkxwBXuqfrJn26IXAd1fL3QNuZUAOmnqAeGFn+yhg4LU89B1F38/hky2+AGW57
	 Gg7kq3M3QV22+3k7B0Hv5LQEe5bJnySyS+1JJt6dbxfa+k4aSJ3Fnb0xEpt67LPFIhNda
	 STF+D/ikJV7ZzmdyWhc0tpl0hjMmInf7HSa65K4cOf8hdcgVS2uWeaZF8ky0JZbUhvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E8BAA1F01563;
	Sun, 13 Dec 2026 13:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168222;
	bh=ODFpZthaQrRSxtHXOuWRcJv2+/VWfZ2oaDzsUTLmsRQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QvdQrCaPbJwihJrF7yb29EHOo70rLyIQ7eXa+UWo0y3zkTCuwdFB1pr8G/b1Huu4n
	 yAc1GpIuHfM7eDaAIWVKfQnGQeJjhlHm+YYrCkFIU15LuHm+vwJHwjFFHD/axtRmhs
	 Jmcqn2FNE2rk0u7DECswz+J7awxtPqS3lo+IuHcrub5O27/fShUaZSspc4oHY48jA3
	 tBoODedBgI4JdDFzY1WEActYVwYSKHNDb8TNE4Z5ZVIIMoQk/KSNcN5M/Cr6fGQ4G+
	 20IYrwbrfTQr38BLuIEYOpIKOva1at0QwhvO3IXVGvVGfKsQzHGFMVW91mBCMZvWz2
	 TsP+cZf9R8Rvw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 75E04534C6;
	Sun, 13 Dec 2026 13:23:41 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Sun, 13 Dec 2026 14:23:36 +0100
Subject: [PATCH v2 1/3] arm64: defconfig: Move bq27xxx into a module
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
Message-Id: <20261213-oneplus-link-bq-fg-v2-1-971328fc8f8e@ixit.cz>
References: <20261213-oneplus-link-bq-fg-v2-0-971328fc8f8e@ixit.cz>
In-Reply-To: <20261213-oneplus-link-bq-fg-v2-0-971328fc8f8e@ixit.cz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1074; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=/3niVi9pi4yg97/Gr/AdJp+QAb5eXoUocQFMEtbpVNM=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrHpxc+4lg6JqO2RGa4XfPRMGiV3XFG82kC5sJG
 ApfmSLqPvCJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCax6cXAAKCRBgAj/E00kg
 crpkD/48+rufIxXZFEAv+z9O/26qLzAveUnnAzGv9EtiVvBZ0b2hFpdKjVvBmtZwl1GWCrofG25
 27l2DqIkyTx5JWlFqB4JD3NjzqK5OV8Lx3jERW54qGo8YqCfk8NRMytvyURt+LNnJFRmIBrvYsf
 oqVYoBi65yGDkgk8NGo8JNr7hBKN44H1lkwGcXECm/9tDhbT0I9CVGgXuyP/SIJo2ZbWEvJT7Qc
 NKyjQ4Eqkl0n/VjIfCTMaGz9sh+21KRDRSCZVLvatE6fQc48jVvIPLhHArq6x7XbKxGTWLapW8B
 0wQZjYLnJQR9oJQivyZOIZo1/RsBx8jOqZI9ZhF3txEPwzfs+81dA29nT0vZGo6xFjrG+NWl9TA
 nEtCvcy0x0MSntN194NUfKMdXhF3HHEvAJJYZY4z2ujk8ZrtsbrSPdTvLAFh7mB5B+d+Va3pyqt
 Q2UbXQ8paSl5Uv5MD/TQ3Atq7xToPWt1/j1B90+1IgfBdUSdRQ1SH460hvhNyb6pHeR6mGvyRA2
 e+V/hHsxfixWHwNo7UHpWozBUfV8IMylYV+dLurK+HOuP4fJv8/pPzUedmvsqrZcP+F4qYz4/Te
 uOx5XxzJO/XB2ahhvqoZOGy+loCKWzJG6Kagy2+rC168RGVC/wm86iiFRdKps4iFAwMh50IuHEL
 1Bac+qYpb9SL5wQ==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

There is no explicit reason for a bq27xxx to be part of the kernel, move
it to the module.

Required enabling link between bq27xxx and pmi8998_charger.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/configs/defconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 2b815cdf0b638..0807f3df3d4d2 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -756,17 +756,17 @@ CONFIG_POWER_RESET_QCOM_PON=m
 CONFIG_POWER_RESET_TORADEX_EC=m
 CONFIG_POWER_RESET_XGENE=y
 CONFIG_POWER_RESET_SYSCON=y
 CONFIG_POWER_RESET_SYSCON_POWEROFF=y
 CONFIG_SYSCON_REBOOT_MODE=y
 CONFIG_NVMEM_REBOOT_MODE=m
 CONFIG_BATTERY_QCOM_BATTMGR=m
 CONFIG_BATTERY_SBS=m
-CONFIG_BATTERY_BQ27XXX=y
+CONFIG_BATTERY_BQ27XXX=m
 CONFIG_BATTERY_MAX17042=m
 CONFIG_CHARGER_MT6360=m
 CONFIG_CHARGER_BQ25890=m
 CONFIG_CHARGER_BQ25980=m
 CONFIG_CHARGER_RK817=m
 CONFIG_SENSORS_ARM_SCMI=y
 CONFIG_SENSORS_ARM_SCPI=y
 CONFIG_SENSORS_GPIO_FAN=m

-- 
2.55.0


