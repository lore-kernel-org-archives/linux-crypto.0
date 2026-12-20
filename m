Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729059;
	b=Y9s0bTF/s0RN4sWS9YinwD7mQc3VWIl8qjLRgKfWmibRMcR9bUUCE2Tb0x8wEDnci7vK
	 Uh9z62gShIGqVMasMT7z3YscKnxQFhldtB6u4RWmmvgM5t8IFNhEYni6F47E84KMBAGri
	 +HH6EtxxYuaFY9A7ekDjg8CRABX+hb9d2E5RY2SF8g9izogLquDmcCkP9yUZmLpMUZ7wt
	 UcQ5z0tx8c1VGad71i3fyp7VJCBTxPcgymZDVM7J+DaioMUDXN4szMHHsruj3ag5Hpsft
	 bx+jBMkcmVs2S1g0gD80gJhPPgjfxOh6+CmFg3SHTlun9NIBusT0prNTc5NxlGNgcKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729059;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NQ+7/BfE/mJzdl5siDY/MZhExnuY0ugWVT+HoWBRqlM=;
	b=gp0ULwEZrGm+PPlx3hmlDm9kawTJzOwwxCFbemuwVcQMF2ymv/MrJVyTDwq6OWf9DpR7
	 zwdq0nQwrz0HXuAMRfBNt0DkaC+4WoWUIGszOtU3m+cjrvaJpvqqqdmHTo8PP+8jc+lgt
	 ln4n46oIna+dUW9Zzcl7u+Kt4a6ZYxx1pcNgpdSZ6tdBzLaB9F9kMHO6CLxcnm1i3zq+r
	 S38WpZn8nm+HBGh88Z/+BJzMGisIf4f+DJ8VxQ/inhponqXIRj1mVg6lTnqvaCykVywL3
	 PC+kf0SIEOK4fsC1ioKlY6iw0HTnv3heW/aB3OTNgWc6+KMQu+52yHIPO5kQCZuqdPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVrTzUg+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1D0D2606A332;
	Sun, 20 Dec 2026 01:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVrTzUg+
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 693F61F000DC;
	Sun, 20 Dec 2026 01:10:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729059;
	bh=NQ+7/BfE/mJzdl5siDY/MZhExnuY0ugWVT+HoWBRqlM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WVrTzUg+d8k1RvT2ZP8Fp//97ZHzlEy9Y2XWZT8DzJXGhR8YCgRkSE6F+JfUHt95P
	 coZqjpDWPG5lLnuowxLM2PzvGnJ2iznFZfpjqVjzbPnlKdHHcUo+Mx2tJkvEcl9/uI
	 JyPB7xVn4IdWK6ArPKztB9OQ5Gd82uz/MP7nHbKr1gGBGNkbm0PAT+HLkTkXK/oJ4m
	 H3R2wlO6133l/r6fZ6/KoO5jn5jkFv0BmKzMVpQmMpT2+4J2ygEGTAg2QgWtdrOxUF
	 LUHEhdtGVNlxBp1nWXwnTQA82ldau7RI4jRgDj2HblPCCiD2WKH5lzQjl2AsUT5Pi/
	 jxu9HK7zDfh3w==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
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
Subject: [PATCH 03/25] tpm: Drain callbacks when cdev registration fails
Date: Sun, 20 Dec 2026 03:10:14 +0200
Message-ID: <20261220011037.1461168-4-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220011037.1461168-1-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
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

