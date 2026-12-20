Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734295;
	b=a+xbUeTvEk/mku7buAPVOhCseynSjIcCQ/KZd3FKjCXmQ4kwOMeclxM6gD5wWzvXXR7j
	 adw7q7BvjvsBiiGN0+8jKvSl6CKBRH+W5++EXArz7qR9xSGQXspKz4nVguoODeG+cCXo+
	 lWPECp+1sfh2MvFdDAs7fbwxPV8qL0M48kPNE+vWNbh78+EuNyuaQb/YQKouD1DwJpLEZ
	 a08c962l8Kf6ukxeqSwZWtJUDV89ewehHBDMuIp+nCkPbfiCKNfLWjTIWTcNiLytp/gyb
	 1sIysoAKCQEaxgDUwUAQMNwehNJ+MiGa36OaKyfR1utdy2yMI1fyBJOeXhOlgM7YByA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734295;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NQ+7/BfE/mJzdl5siDY/MZhExnuY0ugWVT+HoWBRqlM=;
	b=gWl3vdyeHsh0KmKC5Nh5W10oigrgbYZpmDCfsob7343QPSKUSWevEYNgXkwvt2anEeDz
	 0BsR370XgXcAjZ5zCizwdGWTOpb6TYheO5r3W1wqC3XX/CKcJRkBOf5WSLBFfBbkIodPX
	 2iWRYYKkHo/BVvqHEOkLI5fnDRNKDAFVTggEo4XkLiTDAqdulZUfT4Nkb33Dda+YKNebN
	 DkeII92hjzc95Xfwo2g/dYMLlMoIOkvbFUm0tcBDz+YmUASddpEYSxNRLCmIAWEMb2T5Q
	 Wf49gQowyqPJwElzIbzNzliusaxIXQqacwLelJ6RQ/xkm9FATp4+tvKi3uPLx+uTZRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MCP+/FiI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B8F03606A32F;
	Sun, 20 Dec 2026 02:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCP+/FiI
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C0AAE1F000DB;
	Sun, 20 Dec 2026 02:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734295;
	bh=NQ+7/BfE/mJzdl5siDY/MZhExnuY0ugWVT+HoWBRqlM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MCP+/FiIBbMp3hAiHiAbe5oGvBdyu5ZX2NUg9uDe4NTOnm2MgGRl9sky92cuurIav
	 /w4z0K8wHx5eBL4lMtLetRwz0Pc9A37Ty4grQpwQZ9jU35ONK4ASlprpXwo0lK3eah
	 5a4SvjS62DXb2y1MTDckNtPWnttB33Qr0Lu4jDzSAelMPo2Oh8R4EcmjWO6/KfpNiL
	 FKS/+hfLebTovVFT/czhAkbhqVkUulWDbuHQlD/eB5TZeegUiS6qJZUWfEQGho0xrY
	 EYZmo2r0K3Pii5bbMb4+Kk5vGd8vt/z9CaaPM44Tp5Opc7Lr/7V/x8Fw3rdPMNNxm2
	 peyX6CyjHhCSw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kees Cook <kees@kernel.org>,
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
Subject: [PATCH v2 03/25] tpm: Drain callbacks when cdev registration fails
Date: Sun, 20 Dec 2026 04:37:26 +0200
Message-ID: <20261220023749.2382873-4-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220023749.2382873-1-jarkko@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

Removing a cdev after failed registration does not close files that
are already open. TPM callbacks can still run while probe releases
the transport.

Drain callbacks and clear chip->ops before returning the error. Call
tpm_tis_clkrun_enable() directly in the TIS probe unwind so it does not
depend on chip->ops.

Fixes: d972b0523fa9 ("tpm: fix call order in tpm-chip.c")
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-chip.c     | 5 +++++
 drivers/char/tpm/tpm_tis_core.c | 3 +--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index 0be5dbfaa72e..b5cc885c10a3 100644
--- a/drivers/char/tpm/tpm-chip.c
+++ b/drivers/char/tpm/tpm-chip.c
@@ -593,6 +593,11 @@ int tpm_chip_register(struct tpm_chip *chip)
 out_hwrng:
 	if (tpm_is_hwrng_enabled(chip))
 		hwrng_unregister(&chip->hwrng);
+
+	/* A file opened before cdev removal can still hold a chip reference. */
+	down_write(&chip->ops_sem);
+	chip->ops = NULL;
+	up_write(&chip->ops_sem);
 out_ppi:
 	tpm_bios_log_teardown(chip);
 
diff --git a/drivers/char/tpm/tpm_tis_core.c b/drivers/char/tpm/tpm_tis_core.c
index 143ef160820e..1751a0cc283a 100644
--- a/drivers/char/tpm/tpm_tis_core.c
+++ b/drivers/char/tpm/tpm_tis_core.c
@@ -1334,8 +1334,7 @@ int tpm_tis_core_init(struct device *dev, struct tpm_tis_data *priv, int irq,
 	dev_err(dev, "TPM vid 0x%X, did 0x%X init failed with error %d\n",
 		vendor_id, device_id, rc);
 
-	if (chip->ops->clk_enable != NULL)
-		chip->ops->clk_enable(chip, false);
+	tpm_tis_clkrun_enable(chip, false);
 
 	tpm_tis_remove(chip);
 
-- 
2.47.3

