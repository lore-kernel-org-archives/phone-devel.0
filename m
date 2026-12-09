Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846795;
	b=jOK2siY/OyrxfNf5tRYHdDJ/t7EqmlGxHArKQuQm/NqYXrhALrS8H2Fovjivrtew+fG8
	 V3ykuIL5XRw9s5h3GVNHdwYUq0ZK3SzysMI3IZ5Z5RWdsjjfzs23veFh9vRuSRhYv2TP4
	 kpSR6SiTYXrYR+uirDWdeIxESybFUuUKk3ZRW60MbywKQOTfsf+6O4RHtYqwDgxbrRNI1
	 cKn4Bx++sf0cWeIFqjjqhCnHoWFCClhB2DJyYRMC2wzQpAzNDAwyOR3OzkN9gdgvSNNGR
	 bjBn0aTGUwIiqO7ipo9sjhJUBn1N5U5M2tChIZsi1tIOTYHzHGC/PVGzA3bpgC6FRMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bqj0bgU+HgE5QXo0dohn8hSTT/2KOPxnBjXrayGtCvk=;
	b=3+MhX/0QNWzC1uiemJxhmZwjYEEcCB/bKulsTB5iCN58wtgLUe9i66/j90umgm3TqTIk
	 svIsvldR+jdkxfjzvDxMuhnfWKTq/Yr5ZoiMaWkA0SfUChGh65ebsHXCEW0m7t+DUGmRM
	 9KsDXAxuHtfCdXdmHWh+Oe+grwaUeQJg6kf454QGZOMQG3S38WXiK2Vz4qmhUsSh8LHPV
	 ZV/EO4m/jdxwt/wN0qoI7KylkKXtCQqCq5GkrnnNIt3AEXaTl8nzJ5T3ff35SWPScoLie
	 jQzDTuGIXCwqRv4bP2QwHRcJcFuFLP44aG9HUouS7PPSYIACVjKWn+4DS/F0L1zdG1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXhFEW+q;
	arc=none smtp.remote-ip=74.125.228.75
Received: from mail-ed2-f11.google.com (mail-ed2-f11.google.com [74.125.228.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEDF606A31A
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 20:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DEDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXhFEW+q
Received: by mail-ed2-f11.google.com with SMTP id 4fb4d7f45d1cf-6bbd541104bso542982a12.0
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 12:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796846794; x=1797451594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bqj0bgU+HgE5QXo0dohn8hSTT/2KOPxnBjXrayGtCvk=;
        b=DXhFEW+q5atQ71Bj54ccBMi9/qEW8/1FPEH8gIFcu/WYo5MWzBLJMbB8p9RNhkR0Sn
         3vIajfVEDFMIi7vqgw4ZB2+MddbjZupGTR6TaqfwUEQnaVjCzzBKGYh1zQnumI9xTJfl
         tATRpbW8yVVYzJYw+iJgz+TZ6VmRlljjjS4Kpk8cYF42iLTf8KWiuzPip1izdD/6u7wj
         BtdI7uP904ns7YnC+yhbosymCJMtyARnEy8r09dt4tCnyaApmRary0h8DFMFEpF7bOWh
         tZbwVS1Nj+x7bZTh/7Sa53/f2sKfhaEP1N3iCWlolJ6a91biAKxHOn+fjh3W34x50eKn
         ERog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846794; x=1797451594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bqj0bgU+HgE5QXo0dohn8hSTT/2KOPxnBjXrayGtCvk=;
        b=EBmLfEilZdGKLPpXiaRp9Goe1fCNF1gP8/RZeUezEt7oCEjkxa8CyqWM6P820Ec9m1
         P/l6JGKtoPw3UNZYgtpxxvMZ3LkBNxlu0UWrdLtwo1xym2O53I89jkssdmo+mEzS97sN
         Rh7KDPI4Xo6BS90Joc9aLB+Sj1HKgFi/JSQrOB3xS5sRRR0RDnxMuE/iHPoDYOLcdTL4
         z2xmws5SQqhgDqd56W/BNLQogboj1QpsU1+DU7wDPRmX2u5WZXc/4/NWOQDud48dUXkz
         BJtKiDwu8MT9kD4AhQCWRzr65Q1yTLoh7Sb3t7DAIVpZZ+EsCU/RhArs8pDgYqcrIYWI
         A4Bw==
X-Forwarded-Encrypted: i=1; AL+hErGM+Liy96uKYDdmfDSfhL2pZbRY/YNqT0ORqTYmbHfjYnfBYgpcgAy50jil7PdPAGkaJXRrbLXxaE18rw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFsGKxzBfC0ouHvs057OhMubrpjLJ5XShwwzJ1Sh5AU/jWUkAua
	2c4brDvyX5G67zO+5Zy/SpyoVV4EwZ48RnCA6tQhlKLE4Ez3XXXULXDm
X-Gm-Gg: AZFdTZefC1sBssf9Q14RMKfiwWbHbAn9hbFWog6Brr2HRJ3sFwTSRNsjolAcSqmPNv0
	MAQKHX7X27BdtOp7Er4N1wz+CHg4XVG6Ynnk6jcSkBeslsl/ldaOMS4Gt7k21MdLHtcTKv6PUzG
	/liCQ5ijJS1ZXTc9WdnjCb2VZ+xSCtThVlGN96qmImOpZtFatRxGkGXORQquOEH6yy8oF7517n3
	9NfkD8Vp0StsJ/kJkdUD41Sk8i+kypAge0kpxWV/PwZBwPPIQtR4sERRut5rI5cRTYhWF4MH0tY
	TPIzs6manmopnagf87viALSgT5IVXVsfaCUvoZHN76/PXVJMehYdqyJfwBpc61iAE4o4hhGasiA
	2li5s4hq1c0kxDET70yxmfuwgNIu5hY3j+2pQm7rWw5F6UGJ1jTjfa0AltrJJMJIWwN9H/+a8K4
	fE4lyRrP0yLEH6Ec04AGOXu3KnbWNE/92fvei9gdCNT/x8octbQ9yRPDXUo3bCFEi2JMLMtsAEO
	JSqvJXl4eh366N6c1imNKF5vPLJVQ9t2InITkF63n1z8YXlbA9tTzF5fF59vb5cxKDXLmD7HzB4
	daYeY13cj+jKaAQWIabyo2r2ILSunRoyWWw4IfOXruAW6Cfw1odXAe5TTizS4U2oNcB5nvTL7Xt
	F0apEH/dKsx4LX49t66ouQkNSBNlBCXis3TTeT/qwCUGB+A==
X-Received: by 2002:a05:6402:4148:b0:6bc:a422:faaf with SMTP id 4fb4d7f45d1cf-6be65e55577mr2134877a12.16.1796846793574;
        Wed, 09 Dec 2026 12:06:33 -0800 (PST)
Received: from zhongyuan-p1.home (2a02-a46e-9226-0-9e29-88a5-c0df-31d6.fixed6.kpn.net. [2a02:a46e:9226:0:9e29:88a5:c0df:31d6])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66660a10sm984915a12.26.2026.12.09.12.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:06:33 -0800 (PST)
From: Zhongyuan Zhang <zhongyuan026@gmail.com>
To: Val Packett <val@packett.cool>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	dri-devel@lists.freedesktop.org,
	~postmarketos/upstreaming@lists.sr.ht,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] drm/panel: Add atomic versions of panel ops
Date: Wed,  9 Dec 2026 21:06:32 +0100
Message-ID: <20261209200632.359421-1-zhongyuan026@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <fjrm77kea7efb3xpxsqajrki7uzlhvbtwfyjvgnhznt5pisjfj@tfkmlodkjpw6>
References: <fjrm77kea7efb3xpxsqajrki7uzlhvbtwfyjvgnhznt5pisjfj@tfkmlodkjpw6>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Val,

I'm working on mainline support for the Xiaomi 13 Ultra (SM8550). Its panel
is a 1440x3200 command mode AMOLED with DSC and a Novatek controller (the
same f0 55 aa 52 08 page select as your NT37701), and it has the same kind
of per-rate DCS sequences. So I have the same need for the mode in the panel
ops: my local driver is a bridge only so that it can see the mode for
60/90/120 Hz.

Are you planning a v2 along the lines Dmitry suggested (connector state
instead of the CRTC, migrating the callers like 5ade071ba13e)? I'd be glad
to test it on this panel, or to help with it if you are short on time.

One more thing that may be worth keeping in mind for the design. The panel
is LTPO, and msm already registers the self-refresh helper on every DPU CRTC
(for eDP PSR). With my bridge driver marking the connector self-refresh
aware and switching the controller to its idle refresh mode on the disable
that enters self refresh (and back on the enable that leaves it), plus the
DSI manager keeping the link up across it, the phone drops to idle refresh
about a second after the screen goes still and comes back at 120 Hz on the
next frame. On a still screen that is about 90 mA less (-25%) than staying
at 120 Hz, with no visible artefacts. For drm_panel this would need the
atomic ops to be told about self-refresh transitions for panels that ask
for it, while panel_bridge skips the panel ops in self refresh today. It
would be nice if the new ops left room for that.

Thanks,
Zhongyuan
