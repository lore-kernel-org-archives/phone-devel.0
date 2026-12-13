Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178509;
	b=m05ByN+z8AqFivGsiCiuMDedqG7CSuVLrfs2ePWfQ9t+Z7U4b34LxGfr68a2ok+76Qo7
	 KHjatzgrhuwpGrmqo4TDlGj8/0GLkTI6eroUXuQCro4YtX1OpPwsOx3YXzSchidwtDZ0L
	 XYlP6sDLfWMzyp1MF4MqorcEeSkgaCW7MuVBetzCRJGq4OhGSoQ5miRS5hUwisowa8C+V
	 0dywvXzs9LwxlbXR1ug1DXzZ4wYIqTib77vOapEX8YFYR1kqIvL00uMBLecW01ehtlpYe
	 AVQhgo5FM7SclGI7OJa9+Dyb7Un7FaLVjDsv10iklbpeU4Qb4EdsVjQ+ZvGa9eyFaog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178509;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P7V2k8LnPCk1t1Ok2HJJAymxqg1TdcxuFOAiZ5NJWqM=;
	b=V252S0BLiSgGwcDObx4+D6j9xqqW/giWQZ05RNNY+jdGkuDtFxQWERvA4zkwIrDMZfs6
	 CF63LgoqjUDKTc8o23jHkak5wXUjpQgXg1JwwCHUXOpD7pgR4Rm6OzhPQIjipJ8D6kcUK
	 2q3r4D+qNToS6AJcX4DEPTyoYl56xmZT5FQtF0HpnvPmQmOA2eCcptj/JhUVRt30YqPfh
	 jArR2tbOpzDCzlnUSJiXCAjt4rW7NM7Y2OZLcyHlAZNbxJAJZlXn88KrR+f9hkPiXvD+w
	 kdEU22WDZoplI0Pd4rpSB2Mw6nLYPSTA60WP4N4XzWxEiMfwwEzNk4hoLX83GMMaQzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISbqVcGf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FCE606A698;
	Sun, 13 Dec 2026 16:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISbqVcGf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 379891F00936;
	Sun, 13 Dec 2026 16:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178509;
	bh=P7V2k8LnPCk1t1Ok2HJJAymxqg1TdcxuFOAiZ5NJWqM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ISbqVcGf0ncjLAfL23338X7GKlS7XDCKPnLIh0SseavJI0bVQs4lKXtMkLnYUsqCX
	 7g8XVg9zR6eXfK3HyQaGscEP3JcjBu/9F5MDxYXcFSibuK5g7ff17iThXVYYD1rL/P
	 X9N+5aUQKLyHd6n31NFnTktbaupSuj8yTYzEWzGeZLJL+gBY3eF135cBEKKpQkj07O
	 39J9IChb5y+pzfNQm0Y/5+e2oiPjTQroK8cRRgd20W9bHz6I2Y4DLwQc9tyGXmIS2j
	 XWQZt0/GVqVyxTcDHXmpnbLaLkKFe2tmMjVcCJeO1QYlE3cBUVejNlOvY0KdFolLJ7
	 GUTro+aZTjfPg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Luca Weiss <luca.weiss@fairphone.com>
Cc: ~postmarketos/upstreaming@lists.sr.ht,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: milos-fairphone-fp6: Enable GPU
Date: Sun, 13 Dec 2026 10:14:42 -0600
Message-ID: <179717849302.1234987.16309052180626352593.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211-fp6-gpu-v1-1-2059105a9356@fairphone.com>
References: <20261211-fp6-gpu-v1-1-2059105a9356@fairphone.com>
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
Content-Transfer-Encoding: 8bit


On Fri, 11 Dec 2026 10:02:15 +0100, Luca Weiss wrote:
> Configure the path for the zap shader firmware and enable the GPU.

Applied, thanks!

[1/1] arm64: dts: qcom: milos-fairphone-fp6: Enable GPU
      commit: 68a13cd991c4c273e5e49ad0fc2b9a43fd6a7c59

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
