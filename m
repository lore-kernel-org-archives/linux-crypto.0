Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308091;
	b=HVmF/GAWLcRhwaAVX4MKobochjYP6ips69ywT5XD8VtnuOkWQuIEZNcnpOqnvv9uzjf6
	 5Jm3W2TtcVvwfglaBGpcVLDCxqTK1IpnH+jP+ofIwOzDrv1StQ34A2UTjQvRz+84hFzin
	 oMjCJq4Jkl7B2xq4UzZe0pFFzHQKmR63ZuLzTFJNxOAO/36Kx1bySVOHM3Zl44Zeateop
	 TIeYZksqv7H7JMuckwhDV/3ZpUnl8yv/xN7+XwRx1EcNSLh49aUkBQ5K8uSl4fG1idnbb
	 hdwq5AYV4qcB7YEnSkPRGVlKxH+/I2xaGGbMv3d53hGukiG+EnMRBO/vg7m9lWqfbzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308091;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0MVwNKv3f3jsoWal6SY4KTKP1ibkwVfjspfSCs/IyMw=;
	b=EUB5V42G3FyhXtyi50rW3sDd/mNnBGdlLQAtZiaAuE8aWCp3pdW9pNxgyKlMj73rBpWz
	 6xwFBAuE2uMMIBxwclJyOfvzlqp4TKWKEE/TreAHSVfP4zHhYZWT+pE3YHSyIg0aqHw9q
	 zE3EH8FrotVmF4JQm5BkuzreAn2KpkggEZAGRChSbuoygPhMWpMgL+OUCUo4879DBdcLp
	 aUs7hNtkiJcRpxiNg/Num6sDcHTaFD8xDlcVgxEbaSuvIEXOY8xLYaITRekWQFNz6sTFy
	 zcnhAEN9D+laHAFeUomsjiL3a/2+0q1HQjqkyMo8E/ha5Lx2tjLfSZjANqlcVwD1a/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCRCCHOM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF47606A31F;
	Tue, 15 Dec 2026 04:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCRCCHOM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B8EF1F00936;
	Tue, 15 Dec 2026 04:14:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308090;
	bh=0MVwNKv3f3jsoWal6SY4KTKP1ibkwVfjspfSCs/IyMw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YCRCCHOMyYmuCOD3MnORoQFJFfYCG//9pMymvzNgU3Wj3V3zHGUGf8X//Qo5YySRg
	 0bbmc83Fb2hyHunuADVNgfNNCBZGaXRnWcdZDqKeOhmXYwXVLq9M4OasScPijqAIfW
	 WFztvR7HmMOg9mK0DvLgbKM0deEdsDVZ3rvFiWUDsJx5lV9Yk/VOM4RfRGUPzU0fma
	 fARt8kqR2ov6Es2Kcj2HRmwOz+kpgQ06XiBkGD6Ia/FCZPFH0lXFLkGbbCw91Q5LLO
	 X+jcCeGw1SCW907wyMcDl+TolkwGatpmlW37qMmmh9mxXj/BIJclLt/ploIkvvkRCM
	 jzOj437l8x3oQ==
Date: Mon, 14 Dec 2026 20:14:49 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Imre Kaloz <kaloz@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-crypto@vger.kernel.org, linux-mips@vger.kernel.org
Subject: Re: [PATCH 1/4] lib/crypto: mips: Remove duplicate Octeon SHA macro
 definitions
Message-ID: <20261215041449.GC2830@sol>
References: <20261214132952.11288-1-kaloz@kernel.org>
 <20261214132952.11288-2-kaloz@kernel.org>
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
In-Reply-To: <20261214132952.11288-2-kaloz@kernel.org>

On Mon, Dec 14, 2026 at 02:29:49PM +0100, Imre Kaloz wrote:
> The SHA-1, SHA-256 and SHA-512 instruction macros in
> <asm/octeon/crypto.h> are defined twice, identically, since the patch
> adding them was merged through both the crypto and the MIPS trees.
> Remove the second copy.
> 
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>

Applied to libcrypto-next

- Eric
