Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598423;
	b=W7DS39noe2DvvNZsqR1Hw43bqztqW/6EfLm7ugs1+VmGaN0P5HxxSDGZqQgnPypCa/8a
	 Ly6c08Oic2NlmPPtddJpPko3t+OuPk4NiPkOcuLYt8aVRQPND2iQ8we9/gpjgzz1graVk
	 /UIEatJ+AHGMTOWwTEFfD4ZLQKlGzDEqKNr2Bow3reGcJ+LWH1tDP6urQzZxcbQfkMKpU
	 QbzoTO8xoZMSaVHeYqPlKQ7EPeNg4ObQqZpkXgXr5JtUo1S/TqLSlHFXQLlBcpaechKkB
	 cUxyPrXJdIPBnviN4L1/sPTyYZ01aCyl1zQg4+qlmDyBBRtTyggzJT/CBsRvCmlmUIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598423;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c2dcpYgwWPIrylCbpWQoExJJ1xoDxE9k03t2F5AWCO8=;
	b=C6P+yerU/w7F8WbsKvdig0pm2/6hYU2VTlGudBT2RDijbLUooIYUMSYI15j3//f63tqZ
	 /xYLRjYwFrMmuF0TGsW8u107Jfx7Su4bcfhcTV837f6iSHd8Wv+7AVi7fHDpnq0C2o6LX
	 UsKgMN02Or0u3lmEfZgkdj20sxixN2wg48VUvixUrRjovT8MZaV5ERF6H862Qew74S480
	 mI5CI5EMlnT1d1HxDubsa1IWw1o8+R9WMgvyC5fcMBym/CDQF90MiJuSdsGyXAIeS7/Rd
	 8C9liYCW+H+GAx/dpHWxKIIMaYYLQRCm6rFjui+j9oMrqlhcAtmo7wCjD4iLYWzmO8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2RSroad;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BC4606A6A3;
	Fri, 18 Dec 2026 12:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2RSroad
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4F7C1F000DA;
	Fri, 18 Dec 2026 12:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598422;
	bh=c2dcpYgwWPIrylCbpWQoExJJ1xoDxE9k03t2F5AWCO8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a2RSroadtq63oeWexxcgHDaK1XskkvzX5NoZ1eiO/HM4D180bvoEk2j+nEjC7ZkdV
	 xhz59j0tjLdpntrogsfbwX13Hk9eOMAIKi7DfsVLB8GSS4jRRwS+ZNu/bm8I2lSaaz
	 xMLuZGu6no4sFeMTRAT4eNVztwuG76pflOHoQxOuzkei3IG9amZT6qFPN2819VpMuG
	 VQnEtqZ4lfZAz9U3/aNrDRgfvp3r5K4f5yYjk6L3IHNFox3i9JZuipbJlPjdL9Dm+L
	 ld9PGNuWNjHsfVevvbcEyZtPh0py+opDRzVMXhGODa83KsRd3izJkWLFSPs98eH+mN
	 QKwqEYkLku0Pw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>
Subject: Re: Apply "crypto: algif_hash - Allow hmac(sha512) for unpriviledged users" to 7.3
Date: Fri, 18 Dec 2026 07:52:57 -0500
Message-ID: <2026-12-17-1-daily-reply-0039@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216234434.GA2092@sol>
References: <20261216234434.GA2092@sol>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> > Please apply commit 80fb9a85807177d3ca64746d59a68b1c6e8f20a6 to
> > stable/linux-7.3.y, as it fixes a regression in being able to build the
> > Fedora kernel RPM.
>
> Ping.

Queued for 7.3, thanks.

-- 
Thanks,
Sasha
