Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797737025;
	b=pq7fE8cJvdXaRUbOt8S/wGOUvBmKczBYkuLLJCdar1lrxkGmR/C3VJRHtB93BcbFuLDR
	 KfhkcxR8CjxvjhbeMNnaB0sKVIJyA/fNx+gV3BvkhQ2ratD24M/16KPdRHdSZMTbtcNZs
	 zyCR7qVRUf0uLbp0MVSQOZwKiMqQVPNJwq1UqR/IgYkVM2jCx4ILyruI5LxhwkajMTCTo
	 gUW+6mbuiLT0lS0Mht9BNZ59YTNiu1cbP7Sw2Rkylrd2XZ+Vt4Np1ogBeiCmeqaNBkiOz
	 GDqHM5WtMR5mcw/PjR5In1I2u1eAP18jN2yTsJlLQTqbqr758BeezqIKIMp3RMrZPzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797737025;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iL2s5CZeLnOPn5Ah4crvVHgTxknqRHjhFPGCdkt3x1E=;
	b=dx2jdmDGa/Ml5jf+MDoznhgCBn9TzLt6q4DzHynz7qyNSS5s2Ny9OstbiHP8/IrydFPj
	 hPhkWTXn5kWyCrAI/CEED6v+ELelO1P0rNPyTPHTc9+BeF8p0gdLVpJ7C43fSjbNabNvw
	 Exmx1ymG1QlA7nHO3U9BnhLpZ0b6IC/7mA77whC11vGm0N7bSFJ5WsLz11bTLY16y+Znb
	 VUYX5agpcUg5EWuW7zhATBecASSWMA7L/JA7ILNRuqHV08yMEqQTRcPZOvqmxnZMLr0Rt
	 ud3xDaM7otryF7zY7Ir3wbvHmbOVlDMa0H/8q1ae9rbaW6tqElZ2UkwuB4DkAW3sN7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iv1h6Hkf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 153B8606A31A;
	Sun, 20 Dec 2026 03:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iv1h6Hkf
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0BD911F000D9;
	Sun, 20 Dec 2026 03:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797737024;
	bh=iL2s5CZeLnOPn5Ah4crvVHgTxknqRHjhFPGCdkt3x1E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iv1h6HkfmlvI7pU778PzOJVs+xcx+otN1zR04H9dZA4mg/KFZd2JnW4JsxhEbhxYG
	 Glfe2qJ0P++8h1FXvXZS79slBNo1jRKFOMsX2PogH8gnMdLaa85PETexN8h+/UjyXn
	 NZEQ4q1nNzo8ZRvIO0qaw25uSwZotXFaKDVKsk1CBImMekCGkA5JnzWyOb3H0HSDSP
	 KeLH/xgVx1opQgT0Gne3JXVJ5nlLMJOFI2Z+jaKKkMQZW8fymBFKNEMNiqpnGeQG9+
	 GGQhmPikZUpPwYAMlhb2+h7MNmvWuPzxf/O06aoU4+YX3WVKfOIjI0exlAiDdU940x
	 L2efGpdJc5YAA==
Date: Sun, 20 Dec 2026 05:23:40 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: Re: [PATCH v2 17/25] tpm: Use a static parameter body in
 tpm2_create_primary()
Message-ID: <aydKPP4sCCi6B9vq@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
 <20261220023749.2382873-18-jarkko@kernel.org>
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
In-Reply-To: <20261220023749.2382873-18-jarkko@kernel.org>

On Sun, Dec 20, 2026 at 04:37:40AM +0200, Jarkko Sakkinen wrote:
> From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> TPM2_CreatePrimary allocates an 8 KiB scratch buffer for 40 bytes of
> constant parameters. Append a packed big-endian structure instead.
> Derive both TPM2B lengths from their contents and check the total size
> at build time.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> ---
>  drivers/char/tpm/tpm2-sessions.c | 139 ++++++++++++++-----------------
>  1 file changed, 62 insertions(+), 77 deletions(-)
> 
> diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
> index e285ecc01384..0ccf7bb7497c 100644
> --- a/drivers/char/tpm/tpm2-sessions.c
> +++ b/drivers/char/tpm/tpm2-sessions.c
> @@ -1236,93 +1236,78 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
>  static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
>  			       u32 *handle, u8 *name)
>  {
> -	struct tpm_buf *template __free(kfree) = NULL;

This trick can be possibly reused in some other sites too for more
complex protocol constructs.

And should be because it is easily verifiable. It's now very hard
for this function to go absolutely wrong.

Br, Jarkko
