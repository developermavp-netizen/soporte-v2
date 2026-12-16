import { ChevronLeft, ChevronRight } from "lucide-react";
import { Button } from "@/components/ui/button";

interface Props {
  summary: string;
  page: number;
  totalPages: number;
  onPageChange: (page: number) => void;
}

export function PagerFooter({ summary, page, totalPages, onPageChange }: Props) {
  return (
    <div className="flex flex-wrap items-center justify-between gap-3 border-t px-6 py-3">
      <p className="text-xs text-slate-400">{summary}</p>

      {totalPages > 1 && (
        <div className="flex items-center gap-2">
          <Button
            variant="outline"
            size="sm"
            disabled={page === 1}
            onClick={() => onPageChange(page - 1)}
          >
            <ChevronLeft className="size-4" />
            Anterior
          </Button>
          <span className="text-xs text-slate-500">
            Página {page} de {totalPages}
          </span>
          <Button
            variant="outline"
            size="sm"
            disabled={page === totalPages}
            onClick={() => onPageChange(page + 1)}
          >
            Siguiente
            <ChevronRight className="size-4" />
          </Button>
        </div>
      )}
    </div>
  );
}