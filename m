Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854985;
	b=YzBlg5EZsFEXya+CfwqMTPSs3oC4QeEIlxIlcAHcCrgh+8JiF9zLWcUWHLv0BywZiGrg
	 6dzbeODjC0ccX1ZTZOatmNLx+NEZGal41ldIlNw8qGa6QwSr7QYbK0iHpijT57Pnbxvcg
	 HtTmAt+0DSaitlRpj2tXq8T6vWFxDTbTi0zxgIc6Hjn+9NP/lkjxP8qYdZSgct7yWlq2q
	 Uu+jKZZnl37ialzdY3TQmDwt47c94V0USmnRYatXuvxMkIOSlQcpd9gkmoOPoaBZO8Dmh
	 j49pFtZI693A/oxASQ8XFm5xRWZmSUeFXEpP6n7fY5tWmOk4Bi/vAF7c1aZalX/PiFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854985;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=sFyt9B4feZ2z7rfUd8mWV3LhNdxG/CwIJSPE9wPIpk4=;
	b=nROJeUG5dS2UAx7q4w00Vb0RAM6nXz7hYkv2FWP4+gY/2aObCTFOHVqv+n7C7cetfOkv
	 TqKf45FHrGum+9uVi/Rooce661ZdQUIhkaTcQck/N+8F7FkqYoTzNr97NNkfsSz5T333m
	 lGyelOKsqxdV70MB+vIuqncZLh7RhKLvSLnFUp58QWEf5wFmQ7JuWfyUj5OeqGX8b43Vw
	 QDx1O1n2l/Yjr8VNj/EysQ3j9a+Svx1Tp571ai2VirTbclSE49FF7dbfFP9dDNogcnI4u
	 suf7lNQPBHM7iqie1OTLuLYHNbojr4tpPqgANEDqp3mLGeW8BhyzNZGebHZT0HhHcHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCV81v8W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA35606A332;
	Mon, 21 Dec 2026 12:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCV81v8W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797854985;
	b=JOf1HVDGciQm0WNsAVJ8kiUIdcFiBLV3De0UXGmyE5+H++e3YEg+FNZuzcfK0qdyYZIO
	 lRFGBOBugp/Xwu8keSEJUZag9+fkNSsr6lGXME/VSA8jJ/MafxFzujumhsuubTB4bdS1V
	 4stOYRACF6t7fJ35Y/q3XcrpKU2+yV/yrpLe4NyCj+IGmHp7lDrrutx2Fn0Z99NgZ0kuh
	 n+dAE8knJIjNcaqjKNydltxPpJ2u3hnVJdyZW8FvyLMG7JaurEuPogu8CGj7VOovxYGOS
	 Y27jFEP9pzOuRBF9HVseImG84Hy2018sZRskSKjE5mjA9w3j3rMkktkqbvUhBq0gqFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797854985;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=sFyt9B4feZ2z7rfUd8mWV3LhNdxG/CwIJSPE9wPIpk4=;
	b=1yiYS/Jnl7BjWRKQxl3MX00Tl8In6HhVJo6VwDBNy6Ull3lL0VWL/+OnkRAdaC5yt+dJ
	 Nl1nAlKaOoTpw0F3X3UuAgqUAOX4voNd5OmkcpusTNvLp6eyqiLyjTh3JS6yqT7ahHcCZ
	 92QpulfOtL52rDS/2d54+EYY/FWp4UTTM7uSruKwrtR3e9OI4VeYreXDuOk5AHBPEQ7b9
	 Upp5W8z+p2Wh9Db02d0cEC9mr3w0VTVdOExVoBd2dxxcGxfrK1g04tgjXJwDnFyXMd03G
	 U8shdiHRBQQPE2uZE0JiSRPe4ZujlVfe4Zy5xTO6xIDqq5uQ1cyidFn/uHOwSfN8q7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0389E1F000D9;
	Mon, 21 Dec 2026 12:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797854985;
	bh=sFyt9B4feZ2z7rfUd8mWV3LhNdxG/CwIJSPE9wPIpk4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VCV81v8WOtHqtTNur6AEQ398H9wlQxikjDBCnrCshcBizEaVfSCowG7+1DVwIHF7R
	 heSCiNKaqIy9sDvLFrVWqNGv1+tObEynY04HSW3tGnO2yp3JSQbbkBog99gYohr+sh
	 1moe0ZVfI3nuxWbY5/7gQawL9TgtMW2rmgED8CK7/KYTSI3so3nLIoSFLPR0oH1JsP
	 +rb/C8tqvNyRUPTL/xz2j1kVpB/9jnGeGPxfyNcnyH6XVQz9tK9N3l9wipRMf83fu1
	 i4tKTaRqGDI+ld7FYpK4/r6pM6avg17DM12Xer0SeBI++J4T7MEmP1/hWhDTcmCsXO
	 y9w37Iv/+dFrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 580FE56211;
	Mon, 21 Dec 2026 12:09:44 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Subject: [PATCH v4 0/2] Add Reset GPIO to imx258
Date: Mon, 21 Dec 2026 15:00:09 +0300
Message-Id: <20261221-imx258-add-reset-gpio-patch-v4-0-9ca08107e0f5@mainlining.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XNSwrCMBSF4a1Ixl5JbvpIHbkPcZAmaXtB05KUo
 kj3blpQBEWH/xl8586iC+Qi22/uLLiJIvU+RbbdMNNp3zogm5ohx4IrzIEuV8wVaGshuOhGaAf
 qYdCj6cBkUlkr86YyhiVhCK6h66ofT6k7imMfbuvZJJb16aqf7iRAQCFlVaJFXXJ+uGjyZ/Lk2
 10fWrbgE76D1W8QgUPdWCxVJRxi/hWUL1Cg+APKBJayLrKCI9ZCfYDzPD8Alv+0mG0BAAA=
X-Change-ID: 20260825-imx258-add-reset-gpio-patch-c438dd35f9cc
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ondrej Jirman <megi@xff.cz>, linux-media@vger.kernel.org, 
 phone-devel@vger.kernel.org, Muzaffer Kadir <muzafferkadir@mainlining.org>, 
 Rudraksha Gupta <guptarud@gmail.com>, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854982; l=1523;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=9BWzexv5cB6lxqV9nLVVHpOkMY48G6puYgDRc1VAU5U=;
 b=PtnP2Qi1uRf+HEBH6HGNTzqC/0prV5CkTSEi/CkU4BVq0YZg1oP77AbnJ+TUs1U3eeYNNnxG+
 rKfZjy77eLaBPusau2p5EBvZzWT/VNN4Nompu5EarD1EUEQwbYrhtd7
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org

I have a device that is not upstreamed yet (General Mobile Shamrock)
whose camera needs reset gpio to probe, it is documented in
dt-bindings but not implemented in driver.
With adding it rear camera on the device probes correctly.

Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
Changes in v4:
- Fix order of power down.
- Link to v3: https://patch.msgid.link/20261219-imx258-add-reset-gpio-patch-v3-0-73b646022b18@mainlining.org

Changes in v3:
- Tried to improve the commit messages.
- Fixed indention of a line in second patch to fix warning in strict
  checkpatch.
- Rebased to next-20261218.
- Link to v2: https://lore.kernel.org/r/20260829-imx258-add-reset-gpio-patch-v2-0-bfd27891e225@mainlining.org

Changes in v2:
- Moved error handling in power on to gotos as Sakari Ailus requested
- Use fsleep instead of usleep_range as Sakari Ailus requested
- Separated delay after enable and reset gpio patches as Sakari
  Ailus requested
- Link to v1: https://lore.kernel.org/r/20260828-imx258-add-reset-gpio-patch-v1-1-633972d2a700@mainlining.org

---
Muzaffer Kadir (2):
      media: i2c: imx258: Add wait after enabling
      media: i2c: imx258: Add reset-gpio support

 drivers/media/i2c/imx258.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20260825-imx258-add-reset-gpio-patch-c438dd35f9cc

Best regards,
--  
Muzaffer Kadir <muzafferkadir@mainlining.org>


