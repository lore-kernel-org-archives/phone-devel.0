Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797699211;
	b=j9rc/jCe9xzEEiJqrATDNwQi0ks1fHq0AmigsXyHmgq+ZNzHrPEzWUjVZH9SGwkcfI8k
	 Y9A/2mbcIIVCHNWF2xdnWDzNL7mLp+TVWDb1aE7n3w31Rqtf5AyeRJ188yfqPAQx33HhR
	 A4YxU/l4+bsHHLzRD4JCgS1z4rXC1VScSk2XcM/AqwCjWvSUlDliKCNYJU20ooC348EyZ
	 XAXRL32O0B2tAMBb5MauX5EAK3Yx7VF1iLX+HGMLDc3W7vMO2rXBEluk31GbWIa/U1H3d
	 NiyKs+NViCVD+irvWeJtduGRMn/Lu6PI3uh2QOAbwgVXVoN/+oCxU9iIi9niRNFYAbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699211;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=AymnC5OtvQuWuRZ6KJG2xq54SZ8lVc+NRJayOKtlRfU=;
	b=VWgIZkXfHMAKjvWEBrD6YKPz1Ny7TBLj9abueYOYbXDDKIYGKXyRNrPfyXjxd8cERfoQ
	 Ujf4D9CYAbL26nJQgMa5BpIeHznWAO+XgbVPFLoQ2NgFaPhku3Z6R9I9oBPyT50nEStP1
	 FbY3Mab+6QYse5nN5Q293ufIp/TmD5AlKo61cCRU5uO2QI89+SgEUkvM+cAX44nR30VCw
	 5Lr2uAcvZ694YZHuTRLDPK7RsrhWEkvGHwj84gtaTdNH8HMsH+2VeYImCmw7JyttMohad
	 eOQMPvWvMHs3Arr8jkUAIOxrLY9l78B0/TNEbTNPEW8mt998BdRyd91OoA4/gOEv+Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUdVpZ74;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE58606A332;
	Sat, 19 Dec 2026 16:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUdVpZ74
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797699211;
	b=os+H5RylSndh74zo3ByrFVYyE7nVnMIvhqyHnkK7Fx+PHrvguq/ipuuanJpDGuBq0XeJ
	 8WWcajmgjrp4/yjtfRryg9Gu2mjlyQZCRi39ozM3NM1CsnqSmfjtAyIcb3+dsLebL9pFh
	 gQtZlMN6jWfGBIMG4uNd3Am16+8sYTk2x6OzvKdColOz2pHGyZ0xZPFCVSBRpMB/UdFJs
	 BGPbsizCH8aagqMhVWdPeE+yXFNqNZbbXGmwAd6g0tWDKzj2DNMZVkp+vh6UOJnY4cKfC
	 cYhSfFn77n8qeRugkYkJBgeYOw7AQCHp+/ri494DDSc4q4WrF1kzfKuwm/N32cl9ObA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797699211;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=AymnC5OtvQuWuRZ6KJG2xq54SZ8lVc+NRJayOKtlRfU=;
	b=mgXkwp+diVbHanLyYEqvJKD9NTpavBnZ66b40hZzdDT7A0sA5IfPfz9wPXBG++8k+gB2
	 rfiuaJ143EArA6yytJXtnoeYd6PHWBTHfw8r6fl5FRn4GipNSha91fuACjk8biQRw2BIg
	 V/Npc+7MYeNB0hKcxBwcltFb67fLz4D6kFFAufvz4hco3HLV3ejDg32ZbfwjzQr62yAO2
	 OJiMX1cooB4PtrB9/NNxsY0KExhcAgpQYwnwMsIfArRHsKDj4Xb+Wj2XBs9AxKlHliWu7
	 IKCQOTjBruiI8aSHXp+8OnrQGlDYFZCWlnzY+w0HWu73OaSsP1hfPvZNvxMb48/86fA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 78BF31F000D9;
	Sat, 19 Dec 2026 16:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699210;
	bh=AymnC5OtvQuWuRZ6KJG2xq54SZ8lVc+NRJayOKtlRfU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=oUdVpZ74S+vGY4Tocn5jYbU+eAMS3MJMT2sO/99UYBm7WFigQnAOBmhri9ESDKjw3
	 5wFoIuSoET6rAM7N887ggldD5HwA1Y71yYkzxLUnmxeg5oT7fxLmyPKlEo0Vd8dcNY
	 TZd3qd4yiwRMi13QgQ9bYqitaMCSm+7h3+ZfQNB1YDhspLi9xGnUiuafFqth3WFgpq
	 nvTg4LZyI3JqcT+d/sgRO8Dy0EUfAdVVC2pcxhxKj4o8L1l06hG6+AjEbJiVVhBVkh
	 uTGjz6q+6FxZQ5in7pWlek1c2z+BNAVtBdXXPgndwLI2OKO8PHDWyWkkpnFx/PeAG7
	 Fwx7fMNoZNVOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D0A0B55951;
	Sat, 19 Dec 2026 16:53:29 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Subject: [PATCH v3 0/2] Add Reset GPIO to imx258
Date: Sat, 19 Dec 2026 19:52:33 +0300
Message-Id: <20261219-imx258-add-reset-gpio-patch-v3-0-73b646022b18@mainlining.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NQQqDMBCF4atI1p0SJ43GrnqP0kWaRB2oURIRi
 3j3RqFQKLj83+J7C4sukIvsmi0suIki9T6FOGXMtNo3DsimZsix4AolUDejVKCtheCiG6EZqId
 Bj6YFcxHKWiHryhiWhCG4muZdvz9StxTHPrz3synf1q+rDt0phxwKIaoSLeqS81unyb/Ik2/Of
 WjYhk/4C1bHIAKHZ22xVFXuEOUfuK7rB+jDI74cAQAA
X-Change-ID: 20260825-imx258-add-reset-gpio-patch-c438dd35f9cc
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ondrej Jirman <megi@xff.cz>, linux-media@vger.kernel.org, 
 phone-devel@vger.kernel.org, Muzaffer Kadir <muzafferkadir@mainlining.org>, 
 Rudraksha Gupta <guptarud@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797699208; l=1367;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=7u/Rzbk9yNyMK3g1VxtT22z5KkwKadpiZnz4A88lzj4=;
 b=majYsCm8alr4O5lZNqnynLB1L0vM0TmodR5/nhpsXxlipOMZjObFkdfl2uiPdq6OmbqRO6Yh5
 2RFEohe8jTXCaBWgyflosupqiPgUzqoTirh70zs2pXBd6OE2FVSkTCb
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


