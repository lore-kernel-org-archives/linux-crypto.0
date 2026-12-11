Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014372;
	b=ryB9rygHE2n4ZckKGRufVtZDSthJ71jC9WJCxsyxFSWD2HKwIF7EmxhU0nfHaX7M4zbg
	 ZTzBjKl09fUZqvGyKW1k1dsSAyHKsuyO56IiKtWdPjZCPmvsc/bqSEydcMxRyf8nzILpq
	 +ZfHJJAkyXCsl0c+kDhaMs89uO/VgwwEojyOetcfOvK7g9MfuhoazNrdX/2XXBMQsyG0X
	 KfLpc2pdFtywqWppK76i3B1VcyLZSgdqxLqWLLV+dWRywmH6ZXoXPYA06lfOgLy25s09v
	 STGz1wmjS5WXY1bqWkn4n5K9TiI8HOnvnCW3NnD7A4pGcIjdyweelgUD5F3bJ5nAF/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014372;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NHGWOOg/56ZERMpBrVUwA3LEGQG/K2e0yf6AGFtyLXk=;
	b=A0TXBHtv19DtNfiZAfMzAb4eRMSfEmCtZchyL5rzH9ZAhh+GyLaci1w4GDIYyRx3C8Mk
	 nonQqliFE/YbWB+FJiKdIuoJL4PfPWN+RvDeQZWzd40QX265qgrUGurs/yZyVvMAwKX1T
	 TNn3Ga108PYaZ8okQT/xQ7FD3gtk5HxWEGh1q4XgOyX5B3RH3EEYrkBVrM8GY5+mdqLTZ
	 Z3hPPmCvOlzeJcVqeqBXMA/lKezuwue/9BlJ5uAGEBqPRMN6d0nQs4iMf3txNc7X/88hw
	 JtqXGybNkn/82A2WV8Yxv61HuYQKnzLfl8JxkVznvNLJUbxJgsVj9CVwt/NpuEJdp/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Czd8hW9J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EB1F0606A31A;
	Fri, 11 Dec 2026 18:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Czd8hW9J
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id EA89B1F01562;
	Fri, 11 Dec 2026 18:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014371;
	bh=NHGWOOg/56ZERMpBrVUwA3LEGQG/K2e0yf6AGFtyLXk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Czd8hW9JqMD7dDIQgw6Iw4bbvZUvoXiByjHw+p7p+qDmTdkh/wtWW+XnCa0MP2fAn
	 6mrFrslEzzYL7p19SolG72LIA2098tK5ycwr0Zhmvye+QPAvmgYi93djlfamDnIVeW
	 dV3UKVY0SFetK0/ziJpRftVNfct3n6RfK2Ye+pfUXVLFo/awJ8GV7PzA3EFKBxnwf6
	 f/ENFEhsYbqCOpi6EgVbA5iDsj6ABgCbOopGa4v1ekF+NzEsAyk4l9bJGeGsUyEa91
	 ocqvrwWvA3VKhjGgF9OCIeIWu/CHyEqDIduJv8MuZ+aT+Iq7jjizdR56NnBNMb4Vm6
	 C3iirxEaC7CEQ==
Date: Fri, 11 Dec 2026 20:35:56 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>, James Morris <jmorris@namei.org>,
	Lukas Wunner <lukas@wunner.de>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: Re: [PATCH] KEYS: keyctl: Decouple public key operations
Message-ID: <axxCjM3OHv_65w5N@kernel.org>
References: <20261211181216.963169-1-jarkko@kernel.org>
 <sashiko-outbox-264291@kernel.org>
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
In-Reply-To: <sashiko-outbox-264291@kernel.org>

On Fri, Dec 11, 2026 at 06:28:29PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] crypto: CONFIG_ASYMMETRIC_KEY_PKEY defaults to n, breaking
>   existing configs
> - [Medium] crypto: CONFIG_PKCS8_PRIVATE_KEY_PARSER lacks
>   CONFIG_ASYMMETRIC_KEY_PKEY dep
> - [Low] KEYS: commit message refers to CONFIG_KEYCTL_KEY instead of
>   CONFIG_KEYCTL_PKEY

Let's call these A, B and C.

I'd presume that this what we want:

1. Do not follow A.
2. Fix B.
3. Fix C (made a typo).

Please, just say, if I got anything wrong.

Br, Jarkko
