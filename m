Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128516;
	b=1JORo1Xe0W5OU6bocuFLt4jdXL8/xOSj5P7Pt/quyi0eGBO1Ukz2VripOF4RcMC+Ge1S
	 q7l+zqDmhbXDEvkywn/iLyaSfwDew54rWz2H6tunvLzAfistWiYNYn34kDjQQzy4W5oWG
	 YlswKAZFJD4JtPaFADLqLtcI0QmwK1bMQqCrCuSnaV1xovCM/Tc3qML5A6SSrRZcUCg+e
	 16XMMi3WOZJgLwWhwQAJkBn1yctOZxUugd0uXhrdqgwpfXRaDAhME1zbPFGt0BC55Yg/c
	 4dsAUN4GWxeQ4DmNxXJqWiOnqoeMKxiUVEZXgZ79pvNUcgf2AuSmz2ZIvqXAb4Fx0uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128516;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=X48wIhXA6ii/BXPEz/1UF316iyhLgiLZpKzGF2yx8zo=;
	b=EC3GOBXLdEudhP6iZkLIyAn0C77fcSkA7TRwHMK229Nw+6n7sbme456XEJipC9Tw4qX3
	 Bso0DMiyKbbe1MU4ucxjrManDyAg1DdJRuq807n0grG4ZtLtshCx2JFMZAdKO6s3VwP+b
	 ZxNtv0g+/RnSS6uUXjRS9YJuMFkEHp2a2d8GefOx/YdUvhLv8qEpvUHZK1GYbwrXb3VpI
	 23pmO+aVf5nfKk+BWvkLrsGZC0Evmgqb4GUgre3YNKMYDyUH6hylfkdqH36FP7uIGZamm
	 e/Z4JDOR1di6qDNV+K3WanyBIKWwmfR8YAdTjTgbSBMtH+hVj9NbaqQSGxdfu+F/fng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJbnZs8j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C176C606A31D;
	Sun, 13 Dec 2026 02:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJbnZs8j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AF111F00936;
	Sun, 13 Dec 2026 02:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797128516;
	bh=X48wIhXA6ii/BXPEz/1UF316iyhLgiLZpKzGF2yx8zo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RJbnZs8jMOWhckLKotuRZdWtETrpgTSXdbVE1zesH4/XsQz54Aufeeh4zqEwjq22c
	 BpkGJOXqgWBWSya66su/N1OPpIuPDRYRKpk0DhkpzVl46p1k8GNMeTraVG1XZ+5yGk
	 HGvuIQ+TCiLch0WZC25Y9xgrguuvEXo4/nErVJFU6/NrGB0Mq03xi+c2/HGdHSYKW4
	 5jJoCrexRaaRpGG1KeUVguOKQ070cBEpqZR80xYSIsN9qpL0BzAW7EY842g6N1jBl7
	 H0L1er6VTfesrsOPQ7X7ZSIiJXD9Xtv1kaDsprGCY0dEwxhNdxj8+oHGE89KNWrYH6
	 jPHQtq80K1qqA==
Date: Sat, 12 Dec 2026 18:21:49 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>, James Morris <jmorris@namei.org>,
	Lukas Wunner <lukas@wunner.de>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>
Subject: Re: [PATCH v3] KEYS: keyctl: Introduce optional
 CONFIG_ASYMMETRIC_KEY_PKEY
Message-ID: <20261213022149.GA279094@quark>
References: <20261212232652.4115402-1-jarkko@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261212232652.4115402-1-jarkko@kernel.org>

On Sun, Dec 13, 2026 at 01:26:52AM +0200, Jarkko Sakkinen wrote:
> Many kernels need in-kernel signature verification but do not need to
> expose KEYCTL_PKEY_* operations on asymmetric keys to unprivileged
> processes. Enabling CONFIG_ASYMMETRIC_KEY_TYPE currently does both.
> 
> Make these operations opt-in through CONFIG_ASYMMETRIC_KEY_PKEY, which
> depends on CONFIG_ASYMMETRIC_KEY_TYPE and selects CONFIG_KEYCTL_PKEY.
> Require the new option for the PKCS#8 private key parser. When it is
> disabled, omit the keyctl() callbacks and stop selecting CRYPTO_AKCIPHER
> from the public key subtype. In-kernel verification uses CRYPTO_SIG.
> 
> The Turris Omnia and MOX drivers use their own signing key type. Let
> TURRIS_SIGNING_KEY select KEYCTL_PKEY so neither driver needs
> ASYMMETRIC_KEY_TYPE.
> 
> Cc: keyrings@vger.kernel.org
> Cc: linux-crypto@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-security-module@vger.kernel.org
> Cc: David Howells <dhowells@redhat.com>
> Cc: "David S. Miller" <davem@davemloft.net>
> Cc: Herbert Xu <herbert@gondor.apana.org.au>
> Cc: Ignat Korchagin <ignat@linux.win>
> Cc: James Morris <jmorris@namei.org>
> Cc: Jarkko Sakkinen <jarkko@kernel.org>
> Cc: Lukas Wunner <lukas@wunner.de>
> Cc: "Marek Behún" <kabel@kernel.org>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: "Serge E. Hallyn" <serge@hallyn.com>
> Suggested-by: Eric Biggers <ebiggers@kernel.org>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

Reviewed-by: Eric Biggers <ebiggers@kernel.org>

- Eric
