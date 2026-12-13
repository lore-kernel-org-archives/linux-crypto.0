Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178151;
	b=uYsgSqabA4Glo1dtrMOFVwnTW94HRWoQmrfLX4AxGeG7L7Ev8QE/N70Kmk1qXpSRxZuJ
	 /V0cV2eQAIT1taUPF0XZxMSt8RMVQeeOAttl9+t3+ooMkpAYVfexiQYHWl33teRZ0ZJNH
	 sCyIctGoo3GUlWUgWoVvzfUC9rHaCx46tGRCPfgilhEW/+D29x+K9KLbowKT4EnLWRP+j
	 voLN1EiICL5OQQGY9RyIHdwVVaZGr3JdDv5abyLfqrh7L3cc+IMtj3gqzb2NuaEkOa+by
	 qDTMCZXX+lUJOEl0lUjEY8g+viWr5L9vWzycZBQtdBgyrbSa59B994GyoBb0s9Z4bTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178151;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CSw9mMvycyjnSrbdgq7fYjR3NxMK6SG6ACUvKgn7GY8=;
	b=a3nIZ1xuxcLwBM6lxqZXRPFPQsimwTxte63CQGg7ounjDz2m6bhfHy2EJvZN7MEgZQq3
	 xUmvxmuyjeUCK9az6rkOaOCBl1xKb9olwFuJgGGYavZ+N5X1Pz1pelugOlmp3Zzv/Q/MD
	 QD3U89rcBHS7pFauuavV3eA5hy8uCnXUO/XRabazxYP+vYmd+dFx+VAFI/E0T7gNkKMVi
	 epJPeWG7oSMcXH8vIGg8ySToxzO4VCQgdK/HxbcHhVwaY1WAW5A1AiI6GjXq0O15YKZrP
	 c5pYcrofXvosYR5GYSmrv4GweOyJ+XeZ5+StoznoBMASKgvlcLm4JL/V97dQiRFQ9TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=144.76.133.104
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99486606A32C;
	Sun, 13 Dec 2026 16:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99486606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id 540B2174F;
	Sun, 13 Dec 2026 17:09:08 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 1E4A8603BE03; Sun, 13 Dec 2026 17:09:08 +0100 (CET)
Date: Sun, 13 Dec 2026 17:09:08 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>, James Morris <jmorris@namei.org>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: Re: [PATCH v3] KEYS: keyctl: Introduce optional
 CONFIG_ASYMMETRIC_KEY_PKEY
Message-ID: <ax7DJEk1q5PCFMwl@wunner.de>
References: <20261212232652.4115402-1-jarkko@kernel.org>
 <ax5wT1ZmN5pjNR4C@wunner.de>
 <ax7AKgNVpIftW1u1@kernel.org>
 <ax7BLEG3Y20E9Xbd@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax7BLEG3Y20E9Xbd@kernel.org>

On Sun, Dec 13, 2026 at 06:00:44PM +0200, Jarkko Sakkinen wrote:
> Lukas, would it make sense for you if I split this into debatable and
> less debatable patches?

Sure, the cleanups are uncontroversial from my point of view.

My point was just that for anyone reading your patch, it's easier
to see the "meat" of the patch if the distracting / unrelated changes
are separate.

Thanks,

Lukas
