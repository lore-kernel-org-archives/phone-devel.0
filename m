Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427404;
	b=hU+OYiWdP90AjjD02xXKcsSfBxNpwiIYh6DkVvnpytHnv/qvzADr4YMlWu7whuRKU2+a
	 rPTtZN8h41VznP4j22Cgv1NC0lT8hpQc3jQLhUM9scm8UY3+/zL5LhYftvIRykgxG/1cL
	 H4Kc+OB1juBya/KdshG+s7C/U0IK/B2jhquki0hWchwLXwu4AEae4oXEw5MTui6tuWe42
	 HQq8ZHL+bku/9Nv2M2edAPLd0lz9fKkSLUaAqOEXXtWfvW/O+mSgC9IYSatRMi+zSWi3Y
	 0zBLOIqf4xAlA3HiIZ3hpeRIanMjke4GU6jZuGZLBxFTdECBkMHF8vfTQAJUh0oma+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427404;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yl8/rgDRxbmNCa/NsIL8e2i3o3/ptg5FO4pPBNEry78=;
	b=39WSXj9TkaC9uF0ljnpG5y0fiKBgLCq06s+f3jb3a7F3A2Ku2e/lh3jk6AQsdZeYqeDM
	 2CUeuOqX9k/5ux4TuPzuRudNy/LufQLE4TIajVt4Gf/1WBQHRF52EqbC2CZuWd1goDM4S
	 bwTE7Ywd3bYucLQqvzKuTdsF5CdgLfDj+OrCktGiyhyA8Tz2+++wR9NMN109Iz7f6OGFG
	 BeZ651PP/RI+pO2p3zBPPI9Edm/j59Fznj8xEyg4Vv24/TLGiT3pZrHZZ5a+9wCNFJpz/
	 Jib4M+1O1LJsTjT8KUIPfU3uRydxNR7+NRryo8fbFetCWCJ/0A1phKhuewqc3c1RtVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+xxy0Op;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF49606A682;
	Fri,  4 Dec 2026 23:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+xxy0Op
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24D081F00A14;
	Fri,  4 Dec 2026 23:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427404;
	bh=Yl8/rgDRxbmNCa/NsIL8e2i3o3/ptg5FO4pPBNEry78=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E+xxy0OpSeboccQPaFKmxcz+yiccWB7YKgMkmR7PGACjog0UQSZ6SesauJi7I3mRX
	 PiONK0o6UcRzj1CnEouyHKiV36Vl8frNUul/1MxGWTrZrBSy0lmcpNqbN3JvAwTmjM
	 Qgpv6SwERzGCroN1jKsjLh53Fk2pC7lljDcRnQJQkX23VmzpU/MXIwsIUkXQOtQ9Bu
	 WULbAXBgs4a/KZmhIxRL8POmXzcBZ8CLa8veiPup6ZRwlR3CPQC1vbDuIr9GcHHOyo
	 LWh+phc81mXbM7i7RAB2jQA48PJLZ5NAcKb2LCqBS0jrLj99REfZ477fy0tu3kEWXv
	 ZcWlTy4KlzEjg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Casey Connolly <casey.connolly@linaro.org>,
	Abel Vesa <abelvesa@kernel.org>,
	David Heidelberg <david@ixit.cz>
Cc: Alexander Martinz <amartinz@shiftphones.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	Dylan Van Assche <me@dylanvanassche.be>
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-shift-axolotl: Enable sound subsystem
Date: Fri,  4 Dec 2026 17:36:04 -0600
Message-ID: <179642739295.1649732.18313356790648822517.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261122-axolotl-misc-v1-1-27211eded948@ixit.cz>
References: <20261122-axolotl-misc-v1-1-27211eded948@ixit.cz>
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


On Sun, 22 Nov 2026 01:01:14 +0100, David Heidelberg wrote:
> Introduce support for audio speakers and microphones on the SHIFT6mq.
> 
> The SHIFT6mq uses the WCD9340 codec over SLIMbus for the earpiece,
> headset jack, and three microphones (internal bottom, internal back, and
> headset), together with an NXP TFA9890 amplifier over Quaternary MI2S
> for the main speaker. Enable MultiMedia1-6 frontend DAIs and wire up the
> corresponding SLIMbus and speaker backend DAI links.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: sdm845-shift-axolotl: Enable sound subsystem
      commit: 9644111835a397caf69fa163b5ee9aef5a0c04a9

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
