Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842326;
	b=fcTRlj05WfFMSrxifckWiGJICkKf5A7c6TYBFqmv+HbPeojM2kTg+vQfukif/Pgci9cJ
	 4xPC4cr3ZX9zuhp1CN21NlB8AfB1bsFD4l66AEfoOUhJpBnqbr2Sm4BQJkiGejBkY+fq3
	 zB7t2RkI/Qk+LjCgYmQgo7lro3D8fwEqUQfU6Se3pdcX57JDmXYfwoRT926Tz7tvZVqeq
	 aYbIPm+Ks4brA+PZChA3mz/m61zkE3U7pq+GILPPbYm0xnye68PAtcCH8uidy0+W+9H4W
	 rJWW93e4Dc5P2J7EFJTGOnCI7mY/043MAv2wnc4GGY7oDpVy4mPfNbEeKLHXhBYsoOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842326;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mV8HDzySrEuF1mlCPnH2jcWu/YDh1hTG4+JX6l7vt10=;
	b=DgtJjr4vPXF3p0fKx0VuhUlg82X86Xdwh0AwY4FxORT0mpZ4JGE4TEhvUypZjZ8Chhr/
	 FFnVZ8Ix6qXKLjV3smIgR9j2SicbNPKPstu668kvURxYZS7VFthssyWMOmsCKDRbdpkKo
	 s8Po3EVc2jYX0IWPd+IRHkMKyuh8q88NaIRQxEoW8//mjSSfNVCdCPQfS+I5/zbxr7teX
	 dRICYsswYrEMt3+y2vcVoQwt5kW2ILk4M3svo+BH73yZk6PFT/jTm1zUUDnvxFDuk8zLO
	 oaORGTEfoit/6rQtti5rUZ2dnCgJF3s1Wez70GaqXneLMarUx1eCm7Y7NkkwAUE9tZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MW9zLURf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 274C3606A31A;
	Mon, 21 Dec 2026 08:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MW9zLURf
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 421E91F000D9;
	Mon, 21 Dec 2026 08:38:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842325;
	bh=mV8HDzySrEuF1mlCPnH2jcWu/YDh1hTG4+JX6l7vt10=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MW9zLURf0EbfWktNYDqSs+PBQ2FAMsK+ej9x3kesigtWdqjz3prB5I/Hgf8Hw9W3Y
	 bTvbRIDvv0c8XCphFGDCtuVQ5oj+DtBZ8xhDMEvqh5Icw6oaILqgFHPLGooxTuupZn
	 kKVLTwyCDiNyj1mnMuhDzVllkbgJrqae75w1GTLE88OjZ/31E5Kc2jxtzf5AwYCaTk
	 OCZFab3jhyjbhLvhMKXb9Y35CcXnCwhCGY1kDkpg3RtlXIMndd+bu4rOFVeYcnBNf0
	 JKWWDK39PVKYINyBYwcDSCMLpq0ZjAYd3UrA4qkuuyUTTMwh9AYpuh1ZpnRb6O1PX1
	 luC/m4h694aGg==
Date: Mon, 21 Dec 2026 10:38:42 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org,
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
	Shrikanth Hegde <sshegde@linux.ibm.com>
Subject: Re: [PATCH v4 00/17] tpm: Refurbish tpm_transmit_cmd()
Message-ID: <ayjlkqLAuprDmvQL@kernel.org>
References: <20261221073841.3407880-1-jarkko@kernel.org>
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
In-Reply-To: <20261221073841.3407880-1-jarkko@kernel.org>

On Mon, Dec 21, 2026 at 09:38:23AM +0200, Jarkko Sakkinen wrote:
> [1] [PATCH v3 0/8] tpm: Refurbish the vTPM proxy driver
>     https://lore.kernel.org/r/20261220174406.2545901-1-jarkko@kernel.org/
> [2] [PATCH 0/7] tpm: Unsorted collection of bug fixes
>     https://lore.kernel.org/r/20261221061422.2218551-1-jarkko@kernel.org/
[3] [PATCH v4 00/17] tpm: Refurbish tpm_transmit_cmd()
    https://lore.kernel.org/linux-integrity/20261221073841.3407880-1-jarkko@kernel.org/
[4] [PATCH v5 00/38] KEYS: trusted: Embedded TPMKey policy 
    https://lore.kernel.org/keyrings/20261217235106.2732079-1-jarkko@kernel.org/

[1], [2] and [3] are the most recent versions of the corresponding patch
sets and Sashiko did not report issues. They can be applied in any
order, and reviewed independently of each other.

There will be no further updates for [1], [2] and [3] until addressing
possible review feedback.

[4] has shrunk into:

	$ git log --oneline tpm2-refurbish..tpm2-policy|wc -l
	22

Br, Jarkko
