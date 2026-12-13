Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179673;
	b=0rp8XHczLiXxOLxZMzILWZcKk/O89OjSBlrn0xcUsTau20jVu3zqIiI+pWU8Ce0/OyfX
	 Va3WW2pe2EGtrufFih0b+HEzRF/Id+lQ9kzt7QAHjw+hWiUCiREyA6NzEgigbyrL4DUQR
	 uzyZLSMe/UKc05Ft0oRxmsKzbz9zhAMo0Bm7Bo5+kvgOGSpSiW5gW1ekVgvZQUcd+j8vQ
	 wPVr5sYHG6P+B/GxEtf80zLZwhrt+DDOV5IkNcm5I3vELy5zRpfPNHbOAVDuvIlEOu3cc
	 OXPTJpFFt9eatPL2JYfSh8dOim9yy5biUsXc91hTp2GFbU/sEVJuNS8utM3oiC3gghA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179673;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IUl7lgvMKTeuKWOLGnfTQmKu3l1cdkdV0FzfwDijZHM=;
	b=q1UTOvSZpgb6sxKIS93qpQCkevvQeulJOGsMBQ8BZCc6xESufW37QgFtfS715G7ZMBb1
	 ST//mfPQUZJy6vhZ9uCQZNc11sqPh7zLRXxqN1dGqS1BjYrYj6bmLbYcttau09RAHCGAV
	 dM/n33pEVm6onK82r6pdBLkcHpszug+SjveWeNXtzgN1IhaN+Si9tTAxsr34w5zfyv7kh
	 pMfmuikgE3N4AONZEkuiOoTTxwgXVseDCuIr5IHRyIC8A3hPcstgmxl/1DlzQO5i8Ngt+
	 AxoogZ8XJjU8b2ZBlmJ4g6/bvYMJDkOdF7r4CjYG2uVQN80bP1iUDpMXK8CFAYZf1VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QX6uI4MM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 60395606A32E;
	Sun, 13 Dec 2026 16:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QX6uI4MM
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7513A1F00936;
	Sun, 13 Dec 2026 16:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179673;
	bh=IUl7lgvMKTeuKWOLGnfTQmKu3l1cdkdV0FzfwDijZHM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QX6uI4MMzmz8Od1FzctEJUhuozsZz0/WEqNghkpWFKPIaAMlmnEsk3h5ElI+HVpKj
	 CxcMVzxNbl08lIddvvm04ZXUiH/Les9AnZNfD/iFlDfRSZioYJyJIC3FZPW4Lm6VXR
	 MQWWqy5QTZQYWpBza0COnqDBvsePA18M53x6qQ5ZS2qTQCv5uRChnVYvo+dFVLJ2ku
	 +KVdJXF3n1aGKDyYaQpzEvQSVeKdD6tjKtz/i6nrqF2+5rbXArdStLN7RMJjg7IKQV
	 8UaKMjoAEYC5EW8pE6IGGPx9A5FJBBLoQ1Kv9IAIWNRLcmh0oRNJUppEXv0V+NFnng
	 G+054IuWs+5oA==
Date: Sun, 13 Dec 2026 18:32:18 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Lukas Wunner <lukas@wunner.de>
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
Message-ID: <ax7IkscZTYHcwwEA@kernel.org>
References: <20261212232652.4115402-1-jarkko@kernel.org>
 <ax5wT1ZmN5pjNR4C@wunner.de>
 <ax7AKgNVpIftW1u1@kernel.org>
 <ax7BLEG3Y20E9Xbd@kernel.org>
 <ax7DJEk1q5PCFMwl@wunner.de>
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
In-Reply-To: <ax7DJEk1q5PCFMwl@wunner.de>

On Sun, Dec 13, 2026 at 05:09:08PM +0100, Lukas Wunner wrote:
> On Sun, Dec 13, 2026 at 06:00:44PM +0200, Jarkko Sakkinen wrote:
> > Lukas, would it make sense for you if I split this into debatable and
> > less debatable patches?
> 
> Sure, the cleanups are uncontroversial from my point of view.

Controversial or not there is force majeure reason to do this inherited
from SubmittingPatches. I.e, regardless should be split :-) Even if
you fully supported the change as a whole.

> 
> My point was just that for anyone reading your patch, it's easier
> to see the "meat" of the patch if the distracting / unrelated changes
> are separate.

Yes. It's a regression in this patch.

> 
> Thanks,
> 
> Lukas


Br, Jarkko
