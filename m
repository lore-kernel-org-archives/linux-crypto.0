Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068697;
	b=U+q+RBlU7GsZT/QOrq6r98KyDmOaNfRDdnzKY0is3MS+c/n0CNV9KHCi72cXaP8RHa6Q
	 uYs5MDNztrxfsETO0p20r+9pnrVN5+KejpfM3yan7xMErTkoawUdyMCqMASQbpXOPBWWr
	 efgsvdcboVpg9MeqS/9TkBGueUlIfiXDaSRKFij8pJpnHfjpdYpeFvcjYc127gva71x66
	 1XlHAbvW+lmT7GdYt5PPKzledn13XmUmUzuf77YYtT0WKz0zh2zk9DBkIMXKgqDnoBVxI
	 Dkt+p5R/hgxdUtAbNjINtgTDgnJqyGWhfQnMT9qe9qKp5fhgdRE/Inlr2Fs72AEdbkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068697;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bVryCRvRVlmyCT0QtAOwzyY2b3dS46VH/vLwGc9qeRc=;
	b=O0Y28VdRX3MP/8rD0m+JtNKrajfiQpjeNGTWQEedBueP7meFSh+seJs07QKUt/ybER1D
	 iyhZCg60Apq5tEC3wvpKO/6rZB5XeRL2kvEnutUXv7Tk25Uh/4Y6ZVo189kjd3IhyQYpn
	 hqnWfOb/OihaxH1TC3RjRsvisxy7PrQ3nxEzyIkKG+WNTZSwr64q7Pb8wmUXCengo+xTL
	 KaoDAhQ5lmIleDeNSqEJWU5iKrPy1cJxkLWOD1FB+oQA82senP64brUReN0riUSO30qTt
	 y1Qys9hi9+ZE2+0gPNXDNE+i/0uiB5qHeqrvZwehfASqAqms0JBfWjAulsQ45z1lA3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PK+2rrBl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C5E606A31A
	for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 09:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PK+2rrBl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92E7C1F00936;
	Sat, 12 Dec 2026 09:44:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797068696;
	bh=bVryCRvRVlmyCT0QtAOwzyY2b3dS46VH/vLwGc9qeRc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PK+2rrBl26ViF3biojKDv9b+K/stla2ICs9o3CsN3BIpUorCiAU/y5Tfb8xgC2M6Q
	 DQ10mtZbruD2W0MDyjN01o2KlkwA9uskuz5ZtL/Euc7E/yWLKuCs63j+wEzIwCbW/e
	 GzTypkxi4cxjEABsmmVpQkXRm/2tGfRMaVwKBUCFk+tKvV83O3AjK886KOb9MpfTF0
	 tj0wJ5ViAe23pi3008z16Bp0bTHjrFKOzVr7F90c1zYuNVxYqHds7rtTBWqQZ5O7w4
	 lgEvv6NqNAWnsmOjgTVpfXqhaRoS6+fCAvp10lDDXyt5I8q2RYstLBIRRaN+4qTclZ
	 smqZMJaJskWuA==
Message-ID: <sashiko-outbox-265303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: cavium/cpt: unregister algorithms before
 freeing queues
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Jiang" <haojiang@stu.pku.edu.cn>, "George Cherian" <gcherian@marvell.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>
Cc: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-crypto@vger.kernel.org
In-Reply-To: <20261212093019.2753885-1-haojiang@stu.pku.edu.cn>
References: <20261212093019.2753885-1-haojiang@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 09:44:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] crypto: cavium/cpt: cvm_crypto_exit() move leaves UAF open in
  cptvf_remove()
--

commit 0dde7da536eca6f123be9f3089278e9bf0256a89
Author: Hao Jiang <haojiang@stu.pku.edu.cn>

crypto: cavium/cpt: unregister algorithms before freeing queues

This commit moves the cvm_crypto_exit() call in cptvf_remove() ahead of
cptvf_sw_cleanup() so the cavium skcipher algorithms are unregistered
before the VF queues are freed.

> diff --git a/drivers/crypto/cavium/cpt/cptvf_main.c b/drivers/crypto/cavi=
um/cpt/cptvf_main.c
> index e07448098ac03..d021bf71fc598 100644
> --- a/drivers/crypto/cavium/cpt/cptvf_main.c
> +++ b/drivers/crypto/cavium/cpt/cptvf_main.c
> @@ -820,11 +820,11 @@ static void cptvf_remove(struct pci_dev *pdev)
>  		free_irq(pci_irq_vector(pdev, CPT_VF_INT_VEC_E_DONE), cptvf);
>  		free_irq(pci_irq_vector(pdev, CPT_VF_INT_VEC_E_MISC), cptvf);
>  		pci_free_irq_vectors(cptvf->pdev);
> +		cvm_crypto_exit();
>  		cptvf_sw_cleanup(cptvf);
>  		pci_set_drvdata(pdev, NULL);
>  		pci_release_regions(pdev);
>  		pci_disable_device(pdev);
> -		cvm_crypto_exit();
>  	}
>  }

[Severity: High]
Can cvm_enc_dec() still access freed queues and struct cpt_vf after
cvm_crypto_exit() returns?

Even on the last VF, cvm_crypto_exit() -> cav_unregister_algs() ->
crypto_unregister_alg() only unlinks the algorithms from future lookups.
It returns without waiting for already-allocated skcipher tfms or
in-flight cvm_encrypt()/cvm_decrypt() calls to finish.

An open tfm (for instance via unprivileged AF_ALG xts(aes)) does not
block PCI unbind or SR-IOV teardown, and cptvf_remove() neither clears
CPT_FLAG_DEVICE_READY or dev_handle.cdev[] nor drains active requests
before cptvf_sw_cleanup() frees the queues:

CPU0 (PCI unbind)                 CPU1 (open AF_ALG xts(aes) tfm)
cptvf_remove()
  cvm_crypto_exit()
    crypto_unregister_alg()
    (returns with tfm still live)
  cptvf_sw_cleanup(cptvf)
    cleanup_pending_queues()
                                  cvm_encrypt()
                                    cvm_enc_dec()
                                      cdev =3D dev_handle.cdev[cpu]
                                      cptvf_do_request(cdev, ...)
                                        ...
                                          get_free_pending_entry()
                                            <-- use-after-free

In addition, cvm_crypto_exit() decrements dev_handle.dev_count without
locking, never clears dev_handle.cdev[], and only unregisters algorithms
when dev_count reaches zero.  Removing any non-last VF leaves the
algorithms registered and leaves dangling pointers in dev_handle.cdev[].

Finally, cvm_crypto_exit() still runs after cptvf_send_vf_down() and
free_irq() for CPT_VF_INT_VEC_E_DONE (inverting cptvf_probe(), where
cvm_crypto_init() runs last), so requests submitted after free_irq()
never receive a completion interrupt and are dropped without callbacks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212093019.2753=
885-1-haojiang@stu.pku.edu.cn?part=3D1
