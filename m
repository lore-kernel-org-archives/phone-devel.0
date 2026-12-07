Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651774;
	b=RGiE4LoQdgbbK5hSTt5H7+sCN7BwXWunyyd06z74/W7lYld9SZK++a8LOYzgz8LYpy2f
	 D2xVVcIjBIn4Sp5vMAiFaceA94g3C0p+ZgcgquqWsOGQCNEyc8IxOxe2TLWpJylg//XMD
	 5J/Ps2qjgsFFBmZ9edb/+1fG4M+FFmhYNH1aamXP+s7llUmsraTYRRQHR5btcEOe5YLst
	 3CdGu3cs4VM1ADqowoTqkwyYMHvn7dU9NObEkefZfqxWEUXRQmVc9HXg52gPPutn7+8CM
	 G3aVgBEipUaOM9XLk6QhgH0YfcGcZjBvVJJlc56iWBdk/ni3bmG+oLEd51aHA9vZqhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651774;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qKIVKU3ptaJa40cEGPd9z2ez8bAjjhWRMOGcjsxIbNY=;
	b=md5hInPV4ovWiaD8XZQHzVVu7lQ3HSstxwAuY6P/6+XVfVrxfx05iBTrcRgcX8JuEf2w
	 1zrL6spavWGK2wRjZE5vH3J+ZAR0MqVD/+x1N3FXQFFwaeqYWY63ENAqTKLt6wwyJaqx8
	 ciCBz1eyngHsQVOmTJspB8GKIuoKF1vDl8fRL0QHnr9d+hyskuJwUoYgs9IVLfqCp8o1P
	 E+VSpsCcYaKh6ME/9FQk3MuKxphtBGDye0dz/hsbU9I7IuByzP/vfBiaHhlb/Jt2S1+zS
	 TBOozVb/0X6FsHgLeeys/9zAmS9yciuZLjeUZ5dqXu3yWvZXt/mRUkSUzO5+Xs3Vw8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVQtwtW1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A75A606A339;
	Mon,  7 Dec 2026 13:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVQtwtW1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A11101F00936;
	Mon,  7 Dec 2026 13:56:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651773;
	bh=qKIVKU3ptaJa40cEGPd9z2ez8bAjjhWRMOGcjsxIbNY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IVQtwtW1ogzjMV/cRxdHVOJ2Gld98e2WUIAYdmeVGNSX6wlr0Vwobu9XZxpkx+IeQ
	 6SiQwsjN8Wq0Ql/b34T6kqITBCNeAw1hfAocBz4fsOa72K8NW9R4mVSJb6/Q1FMTTL
	 2cNM6Yno5odEDC7NZXyRssxP8yNwuwOf/o3WhtMxm9jl9sN0ULcGLYkqxaYwRTMwaB
	 e/HBQIdVIUx6Yo+3mPEhUc126xc35wJO4jHKKIh7Xqhb2Lj+LrUWHP3+nii0fHjG4F
	 187ceopgYc/eNdbuXf0xdE3y5CaJLdqEDFP51ACK/uStorOq5x7uGBqJwKYWC0gxE6
	 tfP6LrGYoqTSw==
Date: Mon, 7 Dec 2026 07:56:11 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, Felipe Balbi <balbi@kernel.org>,
	phone-devel@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v2] dt-bindings: usb: snps,dwc3-common: Document
 usb-psy-name
Message-ID: <179665177135.3691895.10476965499420000130.robh@kernel.org>
References: <20261123-vantage-dwc3-v2-1-2e741a834411@yahoo.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123-vantage-dwc3-v2-1-2e741a834411@yahoo.com>


On Mon, 23 Nov 2026 00:50:18 +0530, Venkat Yadlapati wrote:
> The dwc3 driver reads usb-psy-name since commit 6f0764b5adea ("usb: dwc3:
> add a power supply for current control") to tell a power supply the
> current the USB host grants, but the property was never documented.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> The dwc3 driver has read usb-psy-name for a long time, but the property
> was never documented. The Motorola Signature uses it to tell the
> qcom_battmgr USB power supply the current the host grants.
> 
> Checked with dt_binding_check and with dtbs_check on the Motorola
> Signature devicetree, which sets the property.
> 
> I used an LLM (Claude) to help write this patch and its commit message.
> I reviewed it.
> ---
> Changes in v2:
> - Drop the Assisted-by trailers and the LLM notes from the commit
>   messages, the LLM use is stated in this cover letter.
> - Move usb-psy-name after phy-names, it split the phys/phy-names pair
>   (Sashiko).
> - Sashiko also asked whether a power supply name belongs in the binding
>   rather than a phandle. The property is not new: dwc3 has read it since
>   commit 6f0764b5adea ("usb: dwc3: add a power supply for current
>   control") and this only documents it. A phandle based description
>   would need a new dwc3 interface; I am happy to do that instead if it
>   is preferred. Its other point, that qcom_battmgr cannot take the
>   limit, no longer holds since commit be5e7367bceb ("power: supply:
>   qcom_battmgr: Allow setting the USB input current limit").
> - Link to v1: https://patch.msgid.link/20261116-vantage-dwc3-v1-1-6abb5a3277f0@yahoo.com
> ---
>  Documentation/devicetree/bindings/usb/snps,dwc3-common.yaml | 7 +++++++
>  1 file changed, 7 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

