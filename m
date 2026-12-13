Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128997;
	b=T7R7qtRl25akC3+F3k1HlRzrjakkrLxBDSd0TU6FPuwnM7uRLG0mb6sSbW0M2Wli75lG
	 H3mQlXthhzFxtnqNo7A9bfXB1EZCqCKxYDkXK8F6jMcQFApmu09mnMVJJ5Uc1XO8G3qLR
	 FFGdbnuTH2Kc0zTptfOhFmxsVTU5YdnjAKNYSGI0gMTEDYre3gLl9pASeqMF1Bewqi5iy
	 lknvn3QKqOpr/q5yZuUPNQ6Kqdp/YONwq/yibH0piyWjlQnKA3s3lYEdXygdPjsANXzHl
	 JfbMNdOdoMN3ri3FA2q1WQ4xZ7ED3dsLI9actgzLHtqsPzcm9uldrYCw7wJYksg7e9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128997;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=4amSUSOkAyUX09wzqyh6wwTnjguxeJMgD3wctCmn0PI=;
	b=PEXdclEu687T6kx4t2VFYXqcV8uGrmdwoixYUto+IICKEhFRna614M2qG5ZAqtdr1jRh
	 KiF4KhFcmmqz6Q4noeqEsaGS7aVyQ5pNNSs9xl9HPix0Py4PlG1qvhM/VW0CI3aS/QwVY
	 dhetkYT7zbgxqMQBwhZV8ANF+fxWgRuTaIPq5i5d8ZdvoMN5irhbei16vNx1SZtOCJsu3
	 RJczTjdOAwgHX1psCqDiyyTcOHqMTjw/2pzRKqjhR39s51K1Jfw8XFIBaMDYBhfEwrZjV
	 +8PygoYx+/PSq5b3aLJDae5MPKc1DZyTxr60L7F2j9H4V5rbCFHfabjJo3hbIEloJeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEX1h1NP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4BBAE606A31D;
	Sun, 13 Dec 2026 02:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEX1h1NP
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5BF841F00936;
	Sun, 13 Dec 2026 02:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797128996;
	bh=4amSUSOkAyUX09wzqyh6wwTnjguxeJMgD3wctCmn0PI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mEX1h1NPMvrUbSMYp2UhwCCbR2Ct2B9lrRsssFECrQ0vfEUEZDYlw9Jfujb2CWWPM
	 NtwYbNXGgDKuDh185IseTnF0aQAAsSL7G0EZeIovpu1jxsKnPgueeZfI6T3nDJulSs
	 LcGM8VMB0Bo7vHw3NqyF7huzsIAfV0K7mi1mot9B526q8zgtf0nnUMaOXfpAJnfYUO
	 XH+8xbX4Cw8PgdZAUwTx3ARSG/kvAKkicRMvmoP70z5+wH1kt/tkRMdo2Do4uFNzID
	 FiuEmNPC/aHYDBNk2FQ+iwuOhqFe/o/yVpIRJ6GwCdP7tSIpsEoareOVN26sqLqX/E
	 nGMvDy7i/enOQ==
Date: Sun, 13 Dec 2026 04:27:17 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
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
Message-ID: <ax4Chezrhm6mCvmL@kernel.org>
References: <20261212232652.4115402-1-jarkko@kernel.org>
 <20261213022149.GA279094@quark>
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
In-Reply-To: <20261213022149.GA279094@quark>

On Sat, Dec 12, 2026 at 06:21:49PM -0800, Eric Biggers wrote:
> On Sun, Dec 13, 2026 at 01:26:52AM +0200, Jarkko Sakkinen wrote:
> > Many kernels need in-kernel signature verification but do not need to
> > expose KEYCTL_PKEY_* operations on asymmetric keys to unprivileged
> > processes. Enabling CONFIG_ASYMMETRIC_KEY_TYPE currently does both.
> > 
> > Make these operations opt-in through CONFIG_ASYMMETRIC_KEY_PKEY, which
> > depends on CONFIG_ASYMMETRIC_KEY_TYPE and selects CONFIG_KEYCTL_PKEY.
> > Require the new option for the PKCS#8 private key parser. When it is
> > disabled, omit the keyctl() callbacks and stop selecting CRYPTO_AKCIPHER
> > from the public key subtype. In-kernel verification uses CRYPTO_SIG.
> > 
> > The Turris Omnia and MOX drivers use their own signing key type. Let
> > TURRIS_SIGNING_KEY select KEYCTL_PKEY so neither driver needs
> > ASYMMETRIC_KEY_TYPE.
> > 
> > Cc: keyrings@vger.kernel.org
> > Cc: linux-crypto@vger.kernel.org
> > Cc: linux-kernel@vger.kernel.org
> > Cc: linux-security-module@vger.kernel.org
> > Cc: David Howells <dhowells@redhat.com>
> > Cc: "David S. Miller" <davem@davemloft.net>
> > Cc: Herbert Xu <herbert@gondor.apana.org.au>
> > Cc: Ignat Korchagin <ignat@linux.win>
> > Cc: James Morris <jmorris@namei.org>
> > Cc: Jarkko Sakkinen <jarkko@kernel.org>
> > Cc: Lukas Wunner <lukas@wunner.de>
> > Cc: "Marek Behún" <kabel@kernel.org>
> > Cc: Paul Moore <paul@paul-moore.com>
> > Cc: "Serge E. Hallyn" <serge@hallyn.com>
> > Suggested-by: Eric Biggers <ebiggers@kernel.org>
> > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> 
> Reviewed-by: Eric Biggers <ebiggers@kernel.org>
> 
> - Eric

Thanks.

It's good to mention CRYPTO_SIG so that the commit message has a sort of
"closure explanation" (or something like this I was thinking anyway),
since it is possible...

Br, Jarkko
