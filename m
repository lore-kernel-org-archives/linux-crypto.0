Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247177;
	b=wqwV3AXy72n1kVPdZ6gkmbGb2O3OapezAYvn/5V6ANqGMBaY/2/Xfu3XSlolV/7q6a3Y
	 Klbq4h+Sx7UXUbki12vlpJ1QqHbiOYteKUtzymeQHY+GEEtpOEIjq0XkqPPxP+DS0nEpt
	 NwxbBq86JlFfTnJHyiE47admqtRLD1wmuHTsKp2G6qBc94hP2mo1Ipe/FzJHfO8vaZH8X
	 jY8zJyZLB4O47MwfLxuYaZj1HPGUDsQt6i2RC/NS+oHpPQVkCWMAhFVbC+wB/y2Isw0BA
	 2XxMKh7CILK/XzM0LuriJdVDQRG32jcv+NkyeHDlJjAkkeZXJjPTxR7dA6pRdAHXRMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247177;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aaNZ+Kuxz2PKGCl3olnWZFg56U6uS0+PMLy6nxApMHg=;
	b=HXG7sf2qkYdCEjmCaOtpjx/p+valCl3AHwq7mNNOFfKRj/UIjHsV2bLuscuAHKBZS4cB
	 63eDExn37xA4A5AbM+QfmEynUS43JbL67a+BBNaYBJRd14ZyL3l0ztdTMhZQGgLEdq9kV
	 emGVozah4fOEkBVxxC82bVB3HHqKUvAUB5OifySwFK7sEJgdwuo2wQTd6XV8fVN1nzbMM
	 nJNTsIXrUsabaAQ3KhoUvRF0X0UUYyowdYJtmLh+UW/tI0ugw9anUBwjBn/28dHdOKDP5
	 peDbkotggN0zzadlXG1uUMmkU+nvMseiljd2gIynwAcqr5sfuAy/0HTHj/QTRg5O1Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loxtRxpX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 33DA7606A681;
	Mon, 14 Dec 2026 11:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loxtRxpX
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6ECA41F00936;
	Mon, 14 Dec 2026 11:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247177;
	bh=aaNZ+Kuxz2PKGCl3olnWZFg56U6uS0+PMLy6nxApMHg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=loxtRxpXlL3JGTwmAbrDT3VJW09QAMoqXpRImX6zoZfzvXFRs1PrOC4tRYUfxzssb
	 nfI2rr4gnEJRwB3DpwZ00PzsnQxPZWaNLXYuHmM78CfjHfb4M9SQ3GmoZrdACIzMyp
	 tFjOvv/18MxtlVrOnQbi4XgeuePuk1o1j4LoZxUBQZOsHniO7h/VP+RXF9wmgiCnnG
	 gS8Th8Kr+kdDJS0K0dHw5QNxzU5jKk1dMKypY0ilw7vb4XHPOF54g7QAMlIkc/vdvc
	 fNJGumZcCpD6T0ZD2a7BUIw/v6cOQWSJEDuuBrGfrF6sgZOaZzyV8MSawDpir/edgp
	 eJSYRA25ezLeA==
Date: Mon, 14 Dec 2026 13:19:33 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Lukas Wunner <lukas@wunner.de>
Cc: Eric Biggers <ebiggers@kernel.org>, keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>, James Morris <jmorris@namei.org>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>
Subject: Re: [PATCH v3] KEYS: keyctl: Introduce optional
 CONFIG_ASYMMETRIC_KEY_PKEY
Message-ID: <ax_QxYVfp_QHNDsK@kernel.org>
References: <20261212232652.4115402-1-jarkko@kernel.org>
 <ax5wT1ZmN5pjNR4C@wunner.de>
 <20261214032500.GA2112@sol>
 <ax-9I9cPMVvCongk@wunner.de>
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
In-Reply-To: <ax-9I9cPMVvCongk@wunner.de>

On Mon, Dec 14, 2026 at 10:55:47AM +0100, Lukas Wunner wrote:
> On Sun, Dec 13, 2026 at 07:25:00PM -0800, Eric Biggers wrote:
> > TURRIS_SIGNING_KEY is a separate key type that doesn't use
> > ASYMMETRIC_KEY_TYPE or ASYMMETRIC_PUBLIC_KEY_SUBTYPE.  So, KEYCTL_PKEY
> > can't depend on or select ASYMMETRIC_PUBLIC_KEY_SUBTYPE.
> > 
> > Also, enabling TURRIS_SIGNING_KEY shouldn't silently enable asymmetric
> > keyctl() operations or CRYPTO_AKCIPHER.
> > 
> > Having a hidden KEYCTL_PKEY symbol selected by each provider, as this
> > patch does, is the right design here.
> 
> Understood, thanks for the explanation.
> 
> Aside from splitting out the cleanups, this is
> Reviewed-by: Lukas Wunner <lukas@wunner.de>
> 
> The patch may cause breakage for iwd users who don't know that they need
> to enable an extra Kconfig item now.  I'm not sure if that's okay.

Thank you, I'll let this rest for a while and think about how to
do this properly.

> 
> Thanks,
> 
> Lukas

Br, Jarkko
